import 'local_store.dart';
import 'secure_store.dart';

/// The browser build is a development preview only, so nothing is persisted.
Future<LocalStore> openLocalStore(SecureStore secure) async =>
    MemoryLocalStore();
