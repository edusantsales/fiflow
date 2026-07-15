// ignore_for_file: avoid_print

import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

// void sendNotification(String title, String message) {
//   if (Platform.isMacOS) {
//     final script = 'display notification "$message" with title "$title"';
//     Process.run('osascript', ['-e', script]);
//   } else {
//     print("🔔 Notificação ($title): $message");
//   }
// }

void sendNotification(String title, String message) {
  if (Platform.isMacOS) {
    // Escapar aspas para não quebrar o script
    final safeTitle = title.replaceAll('"', '\\"');
    final safeMessage = message.replaceAll('"', '\\"');

    // Forçar a exibição de uma janela de diálogo (modal) que não pode ser silenciada
    // por falta de permissões do Terminal ou modo Foco.
    final script = 'display dialog "$safeMessage" with title "$safeTitle" buttons {"OK"} default button "OK"';

    Process.run('osascript', ['-e', script]).catchError((e) {
      print("Erro ao tentar enviar notificação no mac: $e");
      return ProcessResult(0, 1, '', '');
    });
  } else {
    print("🔔 Notificação ($title): $message");
  }
}

Future<double?> getQuote(String ticker) async {
  final url = Uri.parse('https://query1.finance.yahoo.com/v8/finance/chart/$ticker?interval=1m&range=1d');
  try {
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      final result = json['chart']['result'];
      if (result != null && result.isNotEmpty) {
        final meta = result[0]['meta'];
        if (meta['regularMarketPrice'] != null) {
          return (meta['regularMarketPrice'] as num).toDouble();
        }
      }
    } else {
      // Ignoramos erros de status no output principal para manter limpo,
      // mas poderia ser logado.
    }
  } catch (e) {
    // Falha de rede.
  }
  return null;
}

void main() async {
  print("=== Monitor de Investimentos (Dart) ===");
  print("Exemplos: PETR4.SA, KNCA11.SA, BTC-USD, BOVA11.SA");

  stdout.write("Digite o ticket do investimento: ");
  String targetTicker = stdin.readLineSync()?.trim().toUpperCase() ?? '';

  if (targetTicker.isEmpty) {
    print("Nenhum ticket informado. Encerrando.");
    exit(1);
  }

  // Tratamento básico para B3 caso o usuário esqueça o .SA
  if (!targetTicker.endsWith('.SA') && !targetTicker.endsWith('-USD') && targetTicker.length <= 6 && RegExp(r'^[A-Z0-9]+$').hasMatch(targetTicker)) {
    stdout.write("Este ativo precisa do sufixo '.SA' (B3)? (s/n/enter para não): ");
    String addSa = stdin.readLineSync()?.trim().toLowerCase() ?? '';
    if (addSa == 's') {
      targetTicker += '.SA';
    }
  }

  stdout.write("Digite o preço mínimo (ou deixe em branco p/ pular): ");
  String minPriceStr = stdin.readLineSync()?.trim() ?? '';
  double? minPrice = minPriceStr.isNotEmpty ? double.tryParse(minPriceStr.replaceAll(',', '.')) : null;

  stdout.write("Digite o preço máximo (ou deixe em branco p/ pular): ");
  String maxPriceStr = stdin.readLineSync()?.trim() ?? '';
  double? maxPrice = maxPriceStr.isNotEmpty ? double.tryParse(maxPriceStr.replaceAll(',', '.')) : null;

  print("\nMonitorando $targetTicker...");
  print("Mínimo: ${minPrice != null ? minPrice.toStringAsFixed(2) : 'Nenhum'}");
  print("Máximo: ${maxPrice != null ? maxPrice.toStringAsFixed(2) : 'Nenhum'}");
  print("Pressione Ctrl+C para parar.\n");

  while (true) {
    try {
      final currentPrice = await getQuote(targetTicker);
      final now = DateTime.now();
      final timeStr = "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}";

      if (currentPrice == null) {
        print("[$timeStr] Não foi possível ler $targetTicker. Tentando novamente em 60s...");
      } else {
        print("[$timeStr] $targetTicker: ${currentPrice.toStringAsFixed(2)}");

        if (minPrice != null && currentPrice <= minPrice) {
          final msg = "Caiu! $targetTicker atingiu ${currentPrice.toStringAsFixed(2)} (Mín: $minPrice)";
          print("*** ALERTA: $msg ***");
          sendNotification("Alerta de Investimento", msg);
        }

        if (maxPrice != null && currentPrice >= maxPrice) {
          final msg = "Subiu! $targetTicker atingiu ${currentPrice.toStringAsFixed(2)} (Máx: $maxPrice)";
          print("*** ALERTA: $msg ***");
          sendNotification("Alerta de Investimento", msg);
        }
      }
    } catch (e) {
      print("Erro inesperado: $e");
    }

    // Espera 1 minuto antes de checar novamente (cumprindo a regra de no máximo 5 minutos)
    await Future.delayed(Duration(minutes: 1));
  }
}
