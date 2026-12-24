import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'core/providers.dart';
import 'core/storage/open_local_store.dart';
import 'core/storage/secure_store.dart';
import 'features/settings/domain/app_settings.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  const secure = DeviceSecureStore();
  final saved = await secure.read(AppSettings.storageKey);
  final local = await openLocalStore(secure);

  runApp(
    ProviderScope(
      // Errors are shown with a retry button instead of retrying silently.
      retry: (_, _) => null,
      overrides: [
        secureStoreProvider.overrideWithValue(secure),
        localStoreProvider.overrideWithValue(local),
        if (saved != null)
          initialSettingsProvider.overrideWithValue(
            AppSettings.fromJson(jsonDecode(saved) as Map<String, dynamic>),
          ),
      ],
      child: const YosaApp(),
    ),
  );
}
