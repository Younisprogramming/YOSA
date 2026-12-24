import 'package:dio/dio.dart';

import '../storage/secure_store.dart';
import 'api_exception.dart';

/// Talks to the Flask API: unwraps `{data, error}` and refreshes tokens.
class ApiClient {
  ApiClient({required String baseUrl, required this.store, Dio? dio})
    : _dio = dio ?? Dio() {
    _dio.options
      ..baseUrl = '$baseUrl/api/v1'
      ..connectTimeout = const Duration(seconds: 8)
      ..receiveTimeout = const Duration(seconds: 15)
      ..validateStatus = (_) => true;
  }

  static const _accessKey = 'access_token';
  static const _refreshKey = 'refresh_token';

  final Dio _dio;
  final SecureStore store;
  Future<bool>? _refreshing;

  Future<bool> get hasSession async => await store.read(_refreshKey) != null;

  Future<void> saveTokens(Map<String, dynamic> data) async {
    await store.write(_accessKey, data['access_token'] as String);
    await store.write(_refreshKey, data['refresh_token'] as String);
  }

  Future<void> clearTokens() async {
    await store.delete(_accessKey);
    await store.delete(_refreshKey);
  }

  // The envelope's `data` is any JSON value, hence `dynamic`.
  Future<dynamic> get(String path, {Map<String, dynamic>? query}) =>
      _send('GET', path, query: query);
  Future<dynamic> post(String path, [Map<String, dynamic>? body]) =>
      _send('POST', path, body: body);
  Future<dynamic> put(String path, Map<String, dynamic> body) =>
      _send('PUT', path, body: body);
  Future<dynamic> patch(String path, Map<String, dynamic> body) =>
      _send('PATCH', path, body: body);
  Future<dynamic> delete(String path) => _send('DELETE', path);

  Future<Response<dynamic>> _request(
    String method,
    String path, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? query,
    String? token,
  }) async {
    try {
      return await _dio.request<dynamic>(
        path,
        data: body,
        queryParameters: query,
        options: Options(
          method: method,
          headers: {if (token != null) 'Authorization': 'Bearer $token'},
        ),
      );
    } on DioException {
      throw const ApiException.network();
    }
  }

  Future<dynamic> _send(
    String method,
    String path, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? query,
  }) async {
    Future<Response<dynamic>> attempt() async => _request(
      method,
      path,
      body: body,
      query: query,
      token: await store.read(_accessKey),
    );

    var response = await attempt();
    if (response.statusCode == 401 && await _refresh()) {
      response = await attempt();
    }
    return _unwrap(response);
  }

  dynamic _unwrap(Response<dynamic> response) {
    final status = response.statusCode ?? 0;
    final payload = response.data;
    if (payload is! Map<String, dynamic>) {
      throw ApiException('BAD_RESPONSE', status: status >= 400 ? status : 502);
    }
    if (status >= 200 && status < 300) return payload['data'];
    final error = payload['error'] as Map<String, dynamic>?;
    throw ApiException(
      error?['code'] as String? ?? 'UNKNOWN',
      status: status,
      details: error?['details'] as Map<String, dynamic>?,
    );
  }

  /// Concurrent 401s share one refresh request.
  Future<bool> _refresh() =>
      _refreshing ??= _doRefresh().whenComplete(() => _refreshing = null);

  Future<bool> _doRefresh() async {
    final token = await store.read(_refreshKey);
    if (token == null) return false;
    final response = await _request('POST', '/auth/refresh', token: token);
    if (response.statusCode != 200) return false;
    await saveTokens(_unwrap(response) as Map<String, dynamic>);
    return true;
  }
}
