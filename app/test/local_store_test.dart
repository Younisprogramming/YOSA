import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:yosa/core/storage/drift_local_store.dart';
import 'package:yosa/core/storage/local_store.dart';

void main() {
  test('the on-device cache is encrypted and survives reopening', () async {
    final folder = await Directory.systemTemp.createTemp('yosa-db');
    addTearDown(() => folder.delete(recursive: true));
    final file = File('${folder.path}/yosa.db');
    final key = 'ab' * 32;

    var db = openEncryptedDatabase(key, file: file);
    var store = DriftLocalStore(db);
    await store.writeCache('day', '{"weight_kg":80}');
    await store.addToOutbox(
      const OutboxEntry(id: 'a', path: '/water', body: {'volume_ml': 300}),
    );
    await db.close();

    final bytes = String.fromCharCodes(await file.readAsBytes());
    expect(bytes.startsWith('SQLite format 3'), isFalse);
    expect(bytes.contains('weight_kg'), isFalse);

    db = openEncryptedDatabase(key, file: file);
    store = DriftLocalStore(db);
    expect(await store.readCache('day'), '{"weight_kg":80}');
    expect((await store.outbox()).single.body['volume_ml'], 300);
    await db.close();

    final wrong = openEncryptedDatabase('cd' * 32, file: file);
    await expectLater(
      DriftLocalStore(wrong).readCache('day'),
      throwsA(anything),
    );
    await wrong.close();
  });
}
