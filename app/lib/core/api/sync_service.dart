import 'dart:convert';

import '../api/api_client.dart';
import '../api/api_exception.dart';
import '../storage/local_store.dart';

/// Result of a write that may have been queued for later.
enum WriteResult { sent, queued }

class SyncService {
  SyncService(this.api, this.store);

  final ApiClient api;
  final LocalStore store;
  Future<void>? _flushing;

  /// Sends a write now, or queues it when the server cannot be reached.
  Future<WriteResult> send(OutboxEntry entry) async {
    try {
      await api.post(entry.path, entry.body);
      return WriteResult.sent;
    } on ApiException catch (error) {
      if (!error.isOffline) rethrow;
      await store.addToOutbox(entry);
      return WriteResult.queued;
    }
  }

  /// Sends queued writes in order. Stops at the first connection problem.
  Future<void> flush() =>
      _flushing ??= _flush().whenComplete(() => _flushing = null);

  Future<void> _flush() async {
    for (final entry in await store.outbox()) {
      try {
        await api.post(entry.path, entry.body);
      } on ApiException catch (error) {
        // 401 means "sign in again", not "this entry is bad".
        if (error.isOffline || error.status == 401) return;
      }
      // Sent, or rejected for good: keeping it would block the queue forever.
      await store.removeFromOutbox(entry.id);
    }
  }

  /// Returns fresh JSON, or the last saved copy when offline.
  Future<({dynamic data, bool stale})> cachedGet(
    String cacheKey,
    String path, {
    Map<String, dynamic>? query,
  }) async {
    try {
      final data = await api.get(path, query: query);
      await store.writeCache(cacheKey, jsonEncode(data));
      return (data: data, stale: false);
    } on ApiException catch (error) {
      final cached = await store.readCache(cacheKey);
      if (!error.isOffline || cached == null) rethrow;
      return (data: jsonDecode(cached), stale: true);
    }
  }
}
