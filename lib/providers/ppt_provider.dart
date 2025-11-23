import 'package:flutter/material.dart';
import '../data/models/ppt_request_model.dart';
import '../data/services/magicslides_api_service.dart';

class PptProvider extends ChangeNotifier {
  final _api = MagicSlidesApiService();

  bool isLoading = false;
  String? error;
  String? generatedUrl;

  Future<void> generate(PptRequest request) async {
    try {
      isLoading = true;
      error = null;
      generatedUrl = null;
      notifyListeners();

      final url = await _api.generate(request);
      generatedUrl = url;
    } catch (e) {
      error = "Failed to generate presentation. Check internet or accessId.";
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
