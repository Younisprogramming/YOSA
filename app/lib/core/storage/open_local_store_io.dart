import 'dart:math';

import 'drift_local_store.dart';
import 'local_store.dart';
import 'secure_store.dart';

Future<LocalStore> openLocalStore(SecureStore secure) async {
  const name = 'database_key';
  var key = await secure.read(name);
  if (key == null) {
    final random = Random.secure();
    key = [
      for (var i = 0; i < 32; i++)
        random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ].join();
    await secure.write(name, key);
  }
  return DriftLocalStore(openEncryptedDatabase(key));
}
