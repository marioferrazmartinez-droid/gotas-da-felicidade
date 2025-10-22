import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class OpenAIService {
  final _baseUrl = 'https://api.openai.com/v1/chat/completions';

  String get _apiKey => dotenv.env['OPENAI_API_KEY'] ?? '';

  /// Gera uma nova mensagem motivacional simples, sem header/footer fixos
  Future<String> generateMotivationalMessage() async {
    final response = await http.post(
      Uri.parse(_baseUrl),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $_apiKey',
      },
      body: jsonEncode({
        "model": "gpt-4o-mini",
        "messages": [
          {
            "role": "system",
            "content":
            "Você é um gerador de mensagens positivas e motivacionais curtas, com até 250 caracteres. Não use emojis nem hashtags."
          },
          {"role": "user", "content": "Crie uma mensagem inspiradora para o dia."}
        ]
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final text = data['choices'][0]['message']['content']?.trim() ?? '';
      return text;
    } else {
      throw Exception('Erro ao gerar mensagem');
    }
  }

  /// Gera um pequeno texto personalizado de introdução ao compartilhar (opcional)
  Future<String> generateShareText(String message) async {
    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          "model": "gpt-4o-mini",
          "messages": [
            {
              "role": "system",
              "content":
              "Você cria legendas curtas e gentis para acompanhar uma mensagem positiva."
            },
            {
              "role": "user",
              "content":
              "Escreva uma frase curta de convite para compartilhar a seguinte mensagem positiva: '$message'"
            }
          ]
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final intro = data['choices'][0]['message']['content']?.trim() ?? '';
        return intro;
      } else {
        return 'Compartilhando uma gota de felicidade!';
      }
    } catch (e) {
      return 'Compartilhando uma gota de felicidade!';
    }
  }
}
