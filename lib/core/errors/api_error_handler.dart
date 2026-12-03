import 'package:dio/dio.dart';

import 'problem_details.dart';

class ApiErrorHandler {
  static String handle(DioException error) {
    final responseData = error.response?.data;

    // معالجة أخطاء ASP.NET Identity التي تأتي على شكل قائمة
    if (responseData is List) {
      final messages = responseData
          .whereType<Map>()
          .map((item) => item['description'] ?? item['code'])
          .where((item) => item != null)
          .map((item) => item.toString())
          .toList();

      if (messages.isNotEmpty) {
        return messages.join('\n');
      }
    }

    if (responseData is Map) {
      final data = Map<String, dynamic>.from(responseData);

      if (data.containsKey('errors')) {
        final errors = data['errors'] as Map;

        final messages = errors.values
            .expand((value) => value is List ? value : [value])
            .map((value) => value.toString())
            .toList();

        if (messages.isNotEmpty) {
          return messages.join('\n');
        }
      }

      if (data.containsKey('message')) {
        return data['message'].toString();
      }

      if (data.containsKey('title') || data.containsKey('detail')) {
        final problem = ProblemDetails.fromJson(data);

        return problem.detail ??
            problem.title ??
            'An unexpected server error occurred.';
      }
    }

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout. Please try again.';
      case DioExceptionType.sendTimeout:
        return 'Request timeout. Please try again.';
      case DioExceptionType.receiveTimeout:
        return 'Server response timeout.';
      case DioExceptionType.connectionError:
        return 'Unable to connect to the server.';
      case DioExceptionType.cancel:
        return 'Request was cancelled.';
      case DioExceptionType.badResponse:
        return 'Server error: ${error.response?.statusCode}';
      default:
        return error.message ?? 'An unexpected error occurred.';
    }
  }
}