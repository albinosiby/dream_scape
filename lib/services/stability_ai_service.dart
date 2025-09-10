import 'dart:convert';
import 'dart:typed_data';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';

class StabilityAIService {
  final String _apiKey = "sk-QWlAUgAY0x6ftC3xzwIckfP0tVA7T5rj49pyNC3lHbxfTbtu";

  Future<Uint8List> generateImage(String prompt) async {
    if (_apiKey.isEmpty || _apiKey == "YOUR_STABILITY_AI_API_KEY_HERE") {
      throw Exception('🔑 Please add your Stability AI API key in the code');
    }

    final url = Uri.parse(
      'https://api.stability.ai/v1/generation/stable-diffusion-xl-1024-v1-0/text-to-image',
    );
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $_apiKey',
      'Accept': 'application/json',
    };

    final body = jsonEncode({
      'text_prompts': [
        {'text': prompt},
      ],
      'cfg_scale': 7,
      'height': 1024,
      'width': 1024,
      'samples': 1,
      'steps': 30,
    });

    final response = await http.post(url, headers: headers, body: body);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final base64String = data['artifacts'][0]['base64'];
      return base64Decode(base64String);
    } else {
      final error = jsonDecode(response.body);
      throw Exception('Error: ${error['message'] ?? 'Unknown error'}');
    }
  }

  // Share image instead of downloading
  Future<void> shareImage(Uint8List imageData) async {
    try {
      final directory = await getTemporaryDirectory();
      final file = File(
        '${directory.path}/idea_weaver_${DateTime.now().millisecondsSinceEpoch}.png',
      );
      await file.writeAsBytes(imageData);

      await Share.shareXFiles([
        XFile(file.path),
      ], text: 'Check out this AI-generated image from Idea Weaver AI!');
    } catch (e) {
      throw Exception('Error sharing image: $e');
    }
  }
}
