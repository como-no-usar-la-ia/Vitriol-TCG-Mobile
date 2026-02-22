class ApiError implements Exception {
  final String message;
  final int statusCode;
  final String code;

  const ApiError({
    required this.message,
    required this.statusCode,
    this.code = 'UNKNOWN_ERROR',
  });

  @override
  String toString() => 'ApiError($statusCode): $message';
}
