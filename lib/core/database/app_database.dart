import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [SessionRecords, Preferences, CommandQueueEntries, ReadMessages],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(commandQueueEntries, commandQueueEntries.scopeId);
        await m.deleteTable('read_messages');
        await m.createTable(readMessages);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}

AppDatabase buildAppDatabase() => AppDatabase(driftDatabase(name: 'partner'));
