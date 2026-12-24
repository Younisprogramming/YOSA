class ApiException implements Exception {
  const ApiException(this.code, {this.status, this.details});

  const ApiException.network() : this('NETWORK');

  final String code;
  final int? status;
  final Map<String, dynamic>? details;

  /// No usable response: safe to queue the request and retry later.
  bool get isOffline => status == null || status! >= 500;

  @override
  String toString() => 'ApiException($code, $status)';
}
