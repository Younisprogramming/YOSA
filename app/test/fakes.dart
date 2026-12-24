import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yosa/core/api/api_client.dart';
import 'package:yosa/core/providers.dart';
import 'package:yosa/core/storage/local_store.dart';
import 'package:yosa/core/storage/secure_store.dart';
import 'package:yosa/features/session/data/session_controller.dart';

/// Stands in for the server. Set [offline] to simulate a lost connection.
class FakeServer implements HttpClientAdapter {
  bool offline = false;
  final List<RequestOptions> requests = [];

  /// Keyed by `METHOD /path`; returns (status, data or error code).
  final Map<String, (int, Object?) Function(RequestOptions)> routes = {};

  List<RequestOptions> sent(String method, String path) => [
    for (final r in requests)
      if (r.method == method && r.path == path) r,
  ];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (offline) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'offline',
      );
    }
    requests.add(options);
    final route = routes['${options.method} ${options.path}'];
    final (status, value) = route?.call(options) ?? (404, 'NOT_FOUND');
    return ResponseBody.fromString(
      jsonEncode(
        status < 400
            ? {'data': value, 'error': null}
            : {
                'data': null,
                'error': {'code': value},
              },
      ),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

ProviderContainer fakeContainer(
  FakeServer server, {
  MemorySecureStore? secure,
  LocalStore? local,
  DateTime? now,
}) {
  final store = secure ?? MemorySecureStore();
  final dio = Dio()..httpClientAdapter = server;
  return ProviderContainer.test(
    retry: (_, _) => null,
    overrides: [
      secureStoreProvider.overrideWithValue(store),
      localStoreProvider.overrideWithValue(local ?? MemoryLocalStore()),
      apiClientProvider.overrideWithValue(
        ApiClient(baseUrl: 'http://test', store: store, dio: dio),
      ),
      timezoneProvider.overrideWithValue(() async => 'UTC'),
      if (now != null) clockProvider.overrideWithValue(() => now),
    ],
  );
}
