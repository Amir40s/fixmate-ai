import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:fixmate_ai/core/network/constant/api_constants.dart';
import 'package:fixmate_ai/core/service/remote_config.dart';
import 'package:fixmate_ai/features/problem_scan/model/diagnosis_result.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final geminiServiceProvider = Provider<GeminiService>((ref) => GeminiService());

class GeminiService {
  GeminiService()
    : _dio = Dio(
        BaseOptions(
          baseUrl: ApiConstants.geminiBaseUrl,
          connectTimeout: const Duration(seconds: 20),
          sendTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 90),
          headers: {'Content-Type': 'application/json'},
        ),
      );

  final Dio _dio;

  Future<DiagnosisResult> diagnose({
    required String category,
    required String description,
    File? image,
  }) async {
    final apiKey = RemoteConfigService.instance.geminiApiKey.trim();

    if (apiKey.isEmpty) {
      throw Exception('AI service is currently unavailable.');
    }

    if (description.trim().isEmpty && image == null) {
      throw Exception('Please add an image or describe the problem.');
    }

    final parts = <Map<String, dynamic>>[];

    if (image != null) {
      final bytes = await image.readAsBytes();
      final extension = image.path.split('.').last.toLowerCase();

      const mimeTypes = {
        'jpg': 'image/jpeg',
        'jpeg': 'image/jpeg',
        'png': 'image/png',
        'webp': 'image/webp',
      };

      final mimeType = mimeTypes[extension];

      if (mimeType == null) {
        throw Exception('Unsupported image format.');
      }

      parts.add({
        'inline_data': {'mime_type': mimeType, 'data': base64Encode(bytes)},
      });
    }

    parts.add({
      'text': _buildPrompt(category: category, description: description),
    });

    try {
      final response = await _dio.post(
        ApiConstants.geminiGenerateContent(ApiConstants.geminiModel),
        options: Options(headers: {'x-goog-api-key': apiKey}),
        data: {
          'contents': [
            {'role': 'user', 'parts': parts},
          ],
          'generationConfig': {
            'temperature': 0.3,
            'responseMimeType': 'application/json',
            'maxOutputTokens': 4096,
          },
        },
      );

      final data = response.data as Map<String, dynamic>;
      final candidates = data['candidates'] as List<dynamic>?;

      if (candidates == null || candidates.isEmpty) {
        throw Exception('AI could not generate a diagnosis.');
      }

      final candidate = candidates.first as Map<String, dynamic>;
      final content = candidate['content'] as Map<String, dynamic>?;
      final responseParts = content?['parts'] as List<dynamic>?;

      if (responseParts == null || responseParts.isEmpty) {
        throw Exception('AI returned an empty response.');
      }

      final responseText = responseParts
          .whereType<Map<String, dynamic>>()
          .map((part) => part['text']?.toString() ?? '')
          .join()
          .trim();

      if (responseText.isEmpty) {
        throw Exception('AI returned an empty response.');
      }

      final json = jsonDecode(responseText);

      if (json is! Map<String, dynamic>) {
        throw Exception('Invalid diagnosis response.');
      }

      return DiagnosisResult.fromJson(json);
    } on DioException catch (error) {
      final responseData = error.response?.data;
      String? message;

      if (responseData is Map) {
        final apiError = responseData['error'];
        if (apiError is Map) {
          message = apiError['message']?.toString();
        }
      }

      throw Exception(message ?? 'Unable to connect to AI service.');
    } on FormatException {
      throw Exception('AI returned an invalid diagnosis format.');
    }
  }

  String _buildPrompt({required String category, required String description}) {
    return '''
You are FixMate AI, an expert troubleshooting and repair assistant.

Analyze the user's problem using the provided image and description.

CATEGORY:
$category

USER DESCRIPTION:
${description.trim().isEmpty ? 'No description provided.' : description}

Return ONLY valid JSON with this exact structure:

{
  "diagnosisTitle": "Short problem title",
  "diagnosisSubtitle": "Likely cause and explanation",
  "aiSuggestion": "Personalized repair recommendation",
  "confidence": 85,
  "howToFix": [
    "Step 1",
    "Step 2",
    "Step 3"
  ],
  "manualMarkdown": "# Repair Manual\\n\\nDetailed repair instructions...",
  "youtubeVideoUrl": ""
}

IMPORTANT RULES:

1. Diagnose according to the selected category.
2. Never invent symptoms or claim uncertain causes are confirmed.
3. Keep the diagnosis title short and understandable.
4. Provide practical, ordered repair steps.
5. Write a detailed Markdown manual with:
   - Required tools and materials
   - Safety precautions
   - Step-by-step instructions
   - Testing after repair
   - When to contact a professional
6. Never recommend dangerous electrical, gas or mechanical repairs
   without appropriate professional assistance.
7. Confidence must be an integer between 0 and 100.
8. Never invent a YouTube video URL. Return an empty string
   if you cannot identify a reliable video.
9. Include every JSON field.
10. Do not include Markdown code fences around the JSON.
''';
  }
}
