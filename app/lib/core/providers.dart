import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import 'api/api_client.dart';
import 'api/sync_service.dart';
import 'config.dart';
import 'storage/local_store.dart';
import 'storage/secure_store.dart';

/// Overridden in `main` (and in tests) with the opened implementations.
final secureStoreProvider = Provider<SecureStore>(
  (ref) => throw UnimplementedError(),
);
final localStoreProvider = Provider<LocalStore>(
  (ref) => throw UnimplementedError(),
);

final apiClientProvider = Provider<ApiClient>(
  (ref) => ApiClient(
    baseUrl: AppConfig.apiBaseUrl,
    store: ref.watch(secureStoreProvider),
  ),
);

final syncServiceProvider = Provider<SyncService>(
  (ref) =>
      SyncService(ref.watch(apiClientProvider), ref.watch(localStoreProvider)),
);

final clockProvider = Provider<DateTime Function()>((ref) => DateTime.now);

String newClientUuid() => const Uuid().v4();
