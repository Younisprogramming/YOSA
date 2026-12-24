import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'local_store.dart';

part 'drift_local_store.g.dart';

@DataClassName('CacheRow')
class CacheEntries extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

@DataClassName('OutboxRow')
class OutboxEntries extends Table {
  TextColumn get id => text()();
  TextColumn get path => text()();
  TextColumn get body => text()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [CacheEntries, OutboxEntries])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  @override
  int get schemaVersion => 1;
}

/// Opens the database file encrypted with [hexKey].
AppDatabase openEncryptedDatabase(String hexKey, {File? file}) {
  return AppDatabase(
    LazyDatabase(() async {
      final target =
          file ??
          File(
            p.join((await getApplicationSupportDirectory()).path, 'yosa.db'),
          );
      return NativeDatabase.createInBackground(
        target,
        setup: (db) {
          // Fail closed: without the cipher the key would be silently ignored.
          if (db.select('PRAGMA cipher').isEmpty) {
            throw StateError('SQLite encryption is not available');
          }
          db.execute("PRAGMA key = \"x'$hexKey'\"");
          db.select('SELECT count(*) FROM sqlite_master');
        },
      );
    }),
  );
}

class DriftLocalStore implements LocalStore {
  DriftLocalStore(this.db);

  final AppDatabase db;

  @override
  Future<String?> readCache(String key) async {
    final row = await (db.select(
      db.cacheEntries,
    )..where((t) => t.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  @override
  Future<void> writeCache(String key, String value) async {
    await db
        .into(db.cacheEntries)
        .insertOnConflictUpdate(
          CacheEntriesCompanion.insert(key: key, value: value),
        );
  }

  @override
  Future<List<OutboxEntry>> outbox() async {
    final rows = await (db.select(
      db.outboxEntries,
    )..orderBy([(t) => OrderingTerm(expression: t.createdAt)])).get();
    return [
      for (final row in rows)
        OutboxEntry(
          id: row.id,
          path: row.path,
          body: jsonDecode(row.body) as Map<String, dynamic>,
        ),
    ];
  }

  @override
  Future<void> addToOutbox(OutboxEntry entry) async {
    await db
        .into(db.outboxEntries)
        .insertOnConflictUpdate(
          OutboxEntriesCompanion.insert(
            id: entry.id,
            path: entry.path,
            body: jsonEncode(entry.body),
          ),
        );
  }

  @override
  Future<void> removeFromOutbox(String id) async {
    await (db.delete(db.outboxEntries)..where((t) => t.id.equals(id))).go();
  }

  @override
  Future<void> clear() async {
    await db.delete(db.cacheEntries).go();
    await db.delete(db.outboxEntries).go();
  }
}
