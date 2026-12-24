/// A write made while offline, waiting to be sent. [id] is the server's
/// `client_uuid`, so resending it never creates a duplicate.
class OutboxEntry {
  const OutboxEntry({required this.id, required this.path, required this.body});

  final String id;
  final String path;
  final Map<String, dynamic> body;
}

/// On-device cache and offline outbox.
abstract interface class LocalStore {
  Future<String?> readCache(String key);
  Future<void> writeCache(String key, String value);
  Future<List<OutboxEntry>> outbox();
  Future<void> addToOutbox(OutboxEntry entry);
  Future<void> removeFromOutbox(String id);
  Future<void> clear();
}

/// Used by tests and the browser preview.
class MemoryLocalStore implements LocalStore {
  final Map<String, String> _cache = {};
  final Map<String, OutboxEntry> _outbox = {};

  @override
  Future<String?> readCache(String key) async => _cache[key];

  @override
  Future<void> writeCache(String key, String value) async =>
      _cache[key] = value;

  @override
  Future<List<OutboxEntry>> outbox() async => _outbox.values.toList();

  @override
  Future<void> addToOutbox(OutboxEntry entry) async =>
      _outbox[entry.id] = entry;

  @override
  Future<void> removeFromOutbox(String id) async => _outbox.remove(id);

  @override
  Future<void> clear() async {
    _cache.clear();
    _outbox.clear();
  }
}
