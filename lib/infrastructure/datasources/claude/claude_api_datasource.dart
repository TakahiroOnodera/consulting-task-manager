import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../../../core/errors/app_exception.dart';

class ClaudeApiDatasource {
  static const _emulatorUrl =
      'http://127.0.0.1:5001/consulting-task-manager-2026/us-central1/claudeComplete';
  static const _productionUrl =
      'https://us-central1-consulting-task-manager-2026.cloudfunctions.net/claudeComplete';

  String get _functionUrl => kDebugMode ? _emulatorUrl : _productionUrl;

  Future<String> complete(String systemPrompt, String userPrompt) async {
    final response = await http.post(
      Uri.parse(_functionUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'systemPrompt': systemPrompt,
        'userPrompt': userPrompt,
      }),
    );

    if (response.statusCode != 200) {
      throw ClaudeApiException(
        'Claude APIエラー: ${response.statusCode} ${response.body}',
      );
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return data['content'] as String;
  }
}
