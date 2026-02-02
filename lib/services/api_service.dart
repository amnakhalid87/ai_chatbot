import 'package:chatbot_app/constants/urls.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  static const String modelName = "gemini-3-flash-preview";

  Future<String> sendMessage(String userMessage) async {
    try {
      final url = Uri.parse(
        'https://generativelanguage.googleapis.com/v1beta/models/$modelName:generateContent',
      );

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json', 'x-goog-api-key': apiKey},
        body: json.encode({
          'contents': [
            {
              'parts': [
                {'text': userMessage},
              ],
            },
          ],
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final text = data['candidates'][0]['content']['parts'][0]['text'];
        return text ?? "No response";
      } else {
        final errorData = json.decode(response.body);
        final errorMessage = errorData['error']['message'] ?? response.body;
        throw Exception(errorMessage);
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
