import 'dart:typed_data';
import 'package:chatbot_app/constants/urls.dart';
import 'package:http/http.dart' as http;

class ImgGenService {
  String url = "https://api.vyro.ai/v2/image/generations";

  Future<Uint8List?> sendMessage(String prompt) async {
    try {
      var header = {'Authorization': 'Bearer $imagineArtApiKey'};

      var request = http.MultipartRequest('POST', Uri.parse(url));

      request.fields.addAll({
        'prompt': prompt,
        'style': 'realistic',
        'aspect_ratio': '1:1',
        'seed': '5',
      });

      request.headers.addAll(header);

      http.StreamedResponse response = await request.send();

      print('Response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        Uint8List bytes = await response.stream.toBytes();
        return bytes;
      } else {
        String responseBody = await response.stream.bytesToString();
        print('Error ${response.statusCode}: $responseBody');
        return null;
      }
    } catch (e) {
      print('Exception in sendMessage: $e');
      return null;
    }
  }
}
