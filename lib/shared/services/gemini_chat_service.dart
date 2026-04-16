import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../config/local_secrets.dart';

class GeminiChatTurn {
  const GeminiChatTurn({
    required this.role,
    required this.text,
  });

  final String role;
  final String text;
}

class GeminiChatService {
  GeminiChatService._();

  static const List<String> _models = [
    'gemini-2.5-flash',
    'gemini-2.5-flash-lite',
  ];
  static const Duration _requestTimeout = Duration(seconds: 30);
  static const int _maxNetworkRetries = 2;
  static final HttpClient _httpClient = HttpClient()
    ..connectionTimeout = _requestTimeout
    ..idleTimeout = _requestTimeout;

  static Future<String> sendMessage(List<GeminiChatTurn> history) async {
    if (geminiApiKey.trim().isEmpty) {
      throw Exception('Gemini API key is missing.');
    }

    try {
      Exception? lastError;

      for (var i = 0; i < _models.length; i++) {
        final model = _models[i];

        try {
          return await _sendMessageWithModel(history, model);
        } on Exception catch (error) {
          lastError = error;
          final isLastModel = i == _models.length - 1;
          if (!_shouldTryNextModel(error) || isLastModel) {
            throw error;
          }

          await Future<void>.delayed(const Duration(milliseconds: 700));
        }
      }

      throw lastError ?? Exception('Gemini request failed.');
    } on TimeoutException {
      throw Exception(
        'Gemini timeout. Kiem tra internet tren emulator, tat VPN/proxy neu co, roi thu lai.',
      );
    } on SocketException {
      throw Exception(
        'Khong ket noi duoc den Gemini. Kiem tra mang tren emulator/device.',
      );
    } on HandshakeException {
      throw Exception(
        'Loi bao mat khi ket noi Gemini. Thu lai voi mang khac.',
      );
    } on HttpException catch (error) {
      throw Exception(_friendlyHttpMessage(error));
    } catch (_) {
      throw Exception(
        'Khong the ket noi on dinh den Gemini luc nay. Thu lai sau it phut.',
      );
    }
  }

  static Future<String> _sendMessageWithModel(
    List<GeminiChatTurn> history,
    String model,
  ) async {
    Exception? lastError;

    for (var attempt = 0; attempt <= _maxNetworkRetries; attempt++) {
      try {
        return await _sendSingleRequest(history, model);
      } on HttpException catch (error) {
        lastError = Exception(_friendlyHttpMessage(error));
        if (!_isTransientConnectionError(error) || attempt == _maxNetworkRetries) {
          throw lastError!;
        }
        await Future<void>.delayed(Duration(milliseconds: 500 * (attempt + 1)));
      } on SocketException {
        if (attempt == _maxNetworkRetries) {
          rethrow;
        }
        await Future<void>.delayed(Duration(milliseconds: 500 * (attempt + 1)));
      }
    }

    throw lastError ?? Exception('Gemini request failed.');
  }

  static Future<String> _sendSingleRequest(
    List<GeminiChatTurn> history,
    String model,
  ) async {
    final uri = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/$model:generateContent?key=$geminiApiKey',
    );

    final payload = jsonEncode({
      'systemInstruction': {
        'parts': [
          {
            'text': 'You are Tokyo Nihongo AI tutor. '
                'Help users study Japanese in a friendly, practical way. '
                'Reply in Vietnamese unless the user asks for another language. '
                'When useful, include Japanese examples, romaji, meaning, and short practice tips.',
          },
        ],
      },
      'contents': history
          .map(
            (turn) => {
              'role': turn.role,
              'parts': [
                {'text': turn.text},
              ],
            },
          )
          .toList(),
      'generationConfig': {
        'temperature': 0.8,
        'maxOutputTokens': 320,
      },
    });

    final payloadBytes = utf8.encode(payload);
    final request = await _httpClient.postUrl(uri).timeout(_requestTimeout);
    request.headers.contentType = ContentType.json;
    request.headers.set(HttpHeaders.acceptHeader, 'application/json');
    request.headers.set(HttpHeaders.acceptEncodingHeader, 'identity');
    request.headers.set(HttpHeaders.connectionHeader, 'close');
    request.contentLength = payloadBytes.length;
    request.persistentConnection = false;
    request.add(payloadBytes);

    final response = await request.close().timeout(_requestTimeout);
    final body = await response
        .transform(utf8.decoder)
        .join()
        .timeout(_requestTimeout);

    if (response.statusCode < 200 || response.statusCode >= 300) {
      final decodedError = jsonDecode(body) as Map<String, dynamic>;
      final error = decodedError['error'] as Map<String, dynamic>?;
      final message = error?['message']?.toString() ?? 'Gemini request failed.';
      throw Exception(message);
    }

    final decoded = jsonDecode(body) as Map<String, dynamic>;
    final candidates = decoded['candidates'] as List<dynamic>?;

    if (candidates == null || candidates.isEmpty) {
      throw Exception('Gemini returned no response.');
    }

    final firstCandidate = candidates.first as Map<String, dynamic>;
    final content = firstCandidate['content'] as Map<String, dynamic>?;
    final parts = content?['parts'] as List<dynamic>?;

    if (parts == null || parts.isEmpty) {
      throw Exception('Gemini response is empty.');
    }

    final text = parts
        .whereType<Map<String, dynamic>>()
        .map((part) => part['text']?.toString() ?? '')
        .join('\n')
        .trim();

    if (text.isEmpty) {
      throw Exception('Gemini response is empty.');
    }

    return text;
  }

  static bool _shouldTryNextModel(Exception error) {
    return _isHighDemandError(error) || _isConnectionClosedError(error);
  }

  static bool _isHighDemandError(Exception error) {
    final message = error.toString().toLowerCase();
    return message.contains('high demand') ||
        message.contains('resource_exhausted') ||
        message.contains('unavailable') ||
        message.contains('429') ||
        message.contains('503');
  }

  static bool _isConnectionClosedError(Exception error) {
    final message = error.toString().toLowerCase();
    return message.contains('connection closed') ||
        message.contains('receiving data');
  }

  static bool _isTransientConnectionError(HttpException error) {
    final message = error.message.toLowerCase();
    return message.contains('connection closed') ||
        message.contains('receiving data') ||
        message.contains('connection terminated');
  }

  static String _friendlyHttpMessage(HttpException error) {
    final message = error.message.toLowerCase();
    if (message.contains('connection closed') ||
        message.contains('receiving data')) {
      return 'Ket noi Gemini bi ngat giua chung. App se thu lai, ban co the gui lai neu can.';
    }
    return 'Khong nhan duoc phan hoi on dinh tu Gemini luc nay.';
  }
}
