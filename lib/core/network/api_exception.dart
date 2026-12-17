enum ApiFailureType { timeout, connection, badResponse, unknown }

class ApiException implements Exception {
  const ApiException({
    required this.message,
    required this.type,
    this.statusCode,
  });

  final String message;
  final ApiFailureType type;
  final int? statusCode;

  @override
  String toString() => message;
}
