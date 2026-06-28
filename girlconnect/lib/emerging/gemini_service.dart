import 'dart:convert';
import 'package:http/http.dart' as http;
import 'gemini_config.dart';

class GeminiService {
  /// Calls Gemini API to get a chat response given the chat history.
  static Future<String> getChatResponse(List<Map<String, String>> history) async {
    try {
      final url = Uri.parse('${GeminiConfig.baseUrl}?key=${GeminiConfig.apiKeyChatbot}');
      
      final contents = history.map((msg) {
        return {
          'role': msg['role'] == 'user' ? 'user' : 'model',
          'parts': [{'text': msg['text']}]
        };
      }).toList();

      final body = jsonEncode({
        'contents': contents,
        'systemInstruction': {
          'parts': [{'text': GeminiConfig.chatbotSystemPrompt}]
        }
      });

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: body,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final candidates = data['candidates'] as List?;
        if (candidates != null && candidates.isNotEmpty) {
          final text = candidates[0]['content']['parts'][0]['text'] as String?;
          if (text != null) {
            return text.trim();
          }
        }
      }
      return "I'm sorry, I encountered an issue processing that. Can you try again? (Status: ${response.statusCode})";
    } catch (e) {
      return "I'm sorry, I couldn't reach the server right now. Please check your internet connection.";
    }
  }

  /// Calls Gemini API to analyze leader/admin statistics and return predictive insights.
  static Future<String> getPredictiveInsights(String statisticsPrompt) async {
    try {
      final url = Uri.parse('${GeminiConfig.baseUrl}?key=${GeminiConfig.apiKeyPredictiveInsights}');

      final body = jsonEncode({
        'contents': [{
          'role': 'user',
          'parts': [{'text': statisticsPrompt}]
        }],
        'systemInstruction': {
          'parts': [{'text': GeminiConfig.predictiveInsightsSystemPrompt}]
        }
      });

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: body,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final candidates = data['candidates'] as List?;
        if (candidates != null && candidates.isNotEmpty) {
          final text = candidates[0]['content']['parts'][0]['text'] as String?;
          if (text != null) {
            return text.trim();
          }
        }
      }
      return "Unable to load insights at this time. (Status: ${response.statusCode})";
    } catch (e) {
      return "Unable to connect to the AI insights engine. Please try again later.";
    }
  }

  /// Calls Gemini API to get recommendations for a scout in JSON format.
  static Future<String> getRecommendations(String progressPrompt) async {
    try {
      final url = Uri.parse('${GeminiConfig.baseUrl}?key=${GeminiConfig.apiKeyRecommendations}');

      final body = jsonEncode({
        'contents': [{
          'role': 'user',
          'parts': [{'text': progressPrompt}]
        }],
        'systemInstruction': {
          'parts': [{'text': GeminiConfig.recommendationsSystemPrompt}]
        },
        'generationConfig': {
          'responseMimeType': 'application/json'
        }
      });

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: body,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final candidates = data['candidates'] as List?;
        if (candidates != null && candidates.isNotEmpty) {
          final text = candidates[0]['content']['parts'][0]['text'] as String?;
          if (text != null) {
            return text.trim();
          }
        }
      }
      return "[]";
    } catch (e) {
      return "[]";
    }
  }
}
