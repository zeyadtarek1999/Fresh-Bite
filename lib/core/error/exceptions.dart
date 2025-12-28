import '../api/status_code.dart';

class ServerException implements Exception {
  final String message;

  const ServerException(this.message);

  factory ServerException.fromResponse(int statusCode, Map<String, dynamic> response) {
    String? errorMsg;

    switch (statusCode) {
      case StatusCode.badRequest:
      case StatusCode.unauthorized:
      case StatusCode.forbidden:
      case StatusCode.notFound:
      case StatusCode.conflict:
        errorMsg = _extractFirstMessage(response) ?? 'Unexpected Error';
        break;

      case StatusCode.unProcessableEntity:
        final errors = response['data'];

        if (errors is Map<String, dynamic> && errors['errors'] != null) {
          final errorFields = errors['errors'];
          if (errorFields is Map<String, dynamic>) {
            final allMessages = errorFields.values
                .expand((e) => e is List ? e : [e])
                .cast<String>()
                .toList();
            errorMsg = allMessages.join("\n");
          }
        } else if (response['msg'] != null) {
          errorMsg = response['msg'];
        } else {
          errorMsg = 'Validation Error';
        }
        break;

      case StatusCode.internalServerError:
        errorMsg = response['msg'] ?? 'Internal Server Error';
        break;

      default:
        errorMsg = response['msg'] ?? 'Error, Try again!';
        break;
    }

    return ServerException(errorMsg ?? 'Unknown error');
  }

  static String? _extractFirstMessage(Map<String, dynamic> response) {
    try {
      return response['error']?['errors']?[0]?['message'] ??
          response['message'] ??
          response['msg'];
    } catch (_) {
      return null;
    }
  }

  @override
  String toString() {
    return message;
  }
}

class CacheException implements Exception {
  final String message;

  const CacheException(this.message);

  @override
  String toString() {
    return message;
  }
}
