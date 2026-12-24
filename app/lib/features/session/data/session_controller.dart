import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_timezone/flutter_timezone.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/providers.dart';
import '../../settings/domain/app_settings.dart';
import '../domain/account.dart';

final timezoneProvider = Provider<Future<String> Function()>(
  (ref) => () async {
    try {
      return (await FlutterTimezone.getLocalTimezone()).identifier;
    } on Exception {
      return 'Africa/Cairo';
    }
  },
);

class SessionController extends AsyncNotifier<Account?> {
  static const _cacheKey = 'account';

  @override
  Future<Account?> build() async {
    final api = ref.watch(apiClientProvider);
    if (!await api.hasSession) return null;
    try {
      final result = await ref
          .read(syncServiceProvider)
          .cachedGet(_cacheKey, '/account');
      return Account.fromJson(result.data as Map<String, dynamic>);
    } on ApiException catch (error) {
      if (error.status != 401) rethrow;
      // The session cannot be recovered, so start again.
      await api.clearTokens();
      await ref.read(localStoreProvider).clear();
      return null;
    }
  }

  Future<void> createGuest(String name) async {
    final api = ref.read(apiClientProvider);
    final data = await api.post('/auth/guest', {
      'name': name,
      'locale': ref.read(settingsProvider).languageCode,
      'timezone': await ref.read(timezoneProvider)(),
    }) as Map<String, dynamic>;
    await ref.read(localStoreProvider).clear();
    await api.saveTokens(data);
    state = AsyncData(Account.fromJson(data['user'] as Map<String, dynamic>));
  }

  Future<Profile> fetchProfile() async {
    final result = await ref
        .read(syncServiceProvider)
        .cachedGet('profile', '/profile');
    return Profile.fromJson(result.data as Map<String, dynamic>);
  }

  Future<void> saveProfile(Profile profile) async {
    await ref.read(apiClientProvider).put('/profile', profile.toJson());
    final account = state.value;
    if (account != null) {
      state = AsyncData(account.copyWith(hasProfile: true));
    }
    ref.invalidate(profileProvider);
  }

  Future<void> syncLanguage() async {
    try {
      await ref.read(apiClientProvider).patch('/account', {
        'locale': ref.read(settingsProvider).languageCode,
      });
    } on ApiException {
      // The device setting is what matters; the server copy can catch up.
    }
  }

  Future<void> deleteAccount() async {
    await ref.read(apiClientProvider).delete('/account');
    await ref.read(apiClientProvider).clearTokens();
    await ref.read(localStoreProvider).clear();
    final settings = ref.read(settingsProvider);
    await ref
        .read(settingsProvider.notifier)
        .update(AppSettings(languageCode: settings.languageCode));
    state = const AsyncData(null);
  }
}

final sessionProvider = AsyncNotifierProvider<SessionController, Account?>(
  SessionController.new,
);

final profileProvider = FutureProvider<Profile>(
  (ref) => ref.watch(sessionProvider.notifier).fetchProfile(),
);
