import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/ppt_request_model.dart';

class MagicSlidesApiService {
  static const _url =
      'https://api.magicslides.app/public/api/ppt_from_topic';

  Future<String> generate(PptRequest req) async {
    final response = await http.post(
      Uri.parse(_url),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(req.toJson()),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200 && data['success'] == true) {
      return data['data']['url'];
    } else {
      throw Exception(data['message'] ?? 'API failed');
    }
  }
}
