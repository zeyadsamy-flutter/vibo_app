class CacheException implements Exception {
  final String message;
  final Object? originalError;

  const CacheException([
    this.message = 'Failed to access local storage.',
    this.originalError,
  ]);

  @override
  String toString() => 'CacheException: $message';
}
