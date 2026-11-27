import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:unitracker/data/sqlite_store.dart';
import 'package:unitracker/models/application.dart';

/// Runs the real storage code against SQLite on this computer.
void main() {
  late Directory folder;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  setUp(() async {
    folder = await Directory.systemTemp.createTemp('unitracker');
    await databaseFactory.setDatabasesPath(folder.path);
  });

  tearDown(() => folder.delete(recursive: true));

  test('everything survives closing and reopening', () async {
    var store = await SqliteStore.open();
    final saved = await store.save(Application(
      university: 'Bocconi',
      programme: 'MSc Finance',
      city: 'Milan',
      country: 'Italy',
      status: ApplicationStatus.preparing,
      tuition: 16000,
      duration: '2 years',
      deadline: DateTime(2027, 1, 15),
      scholarshipPercent: 25,
      website: 'unibocconi.it',
      documents: const [
        DocumentItem('Passport', done: true),
        DocumentItem('CV'),
      ],
    ));
    await store.close();

    store = await SqliteStore.open();
    final loaded = (await store.loadAll()).single;
    await store.close();

    expect(loaded.id, saved.id);
    expect(loaded.university, 'Bocconi');
    expect(loaded.programme, 'MSc Finance');
    expect(loaded.city, 'Milan');
    expect(loaded.country, 'Italy');
    expect(loaded.status, ApplicationStatus.preparing);
    expect(loaded.tuition, 16000);
    expect(loaded.duration, '2 years');
    expect(loaded.deadline, DateTime(2027, 1, 15));
    expect(loaded.scholarshipPercent, 25);
    expect(loaded.website, 'unibocconi.it');
    expect(loaded.documents.map((d) => (d.name, d.done)),
        [('Passport', true), ('CV', false)]);
  });

  test('saving again updates instead of adding', () async {
    final store = await SqliteStore.open();
    final saved = await store
        .save(const Application(university: 'A', programme: 'MSc'));
    await store.save(saved.copyWith(status: ApplicationStatus.accepted));
    final all = await store.loadAll();
    await store.close();

    expect(all.single.status, ApplicationStatus.accepted);
    expect(all.single.documents, hasLength(defaultDocuments.length));
    expect(all.single.tuition, isNull);
    expect(all.single.deadline, isNull);
  });

  test('deleting an application deletes its documents', () async {
    final store = await SqliteStore.open();
    final saved = await store
        .save(const Application(university: 'A', programme: 'MSc'));
    await store.delete(saved.id!);
    await store.close();

    final db = await openDatabase(p.join(folder.path, 'unitracker.db'));
    final documents = await db.query('documents');
    await db.close();

    expect(documents, isEmpty);
  });
}
