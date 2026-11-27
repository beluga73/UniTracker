import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../models/application.dart';
import 'store.dart';

class SqliteStore implements Store {
  SqliteStore._(this._db);

  final Database _db;

  static Future<SqliteStore> open() async {
    final path = p.join(await getDatabasesPath(), 'unitracker.db');
    final db = await openDatabase(
      path,
      version: 1,
      onConfigure: (db) => db.execute('PRAGMA foreign_keys = ON'),
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE applications (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            university TEXT NOT NULL,
            programme TEXT NOT NULL,
            city TEXT NOT NULL,
            country TEXT NOT NULL,
            status TEXT NOT NULL,
            tuition INTEGER,
            duration TEXT NOT NULL,
            deadline TEXT,
            scholarship_percent INTEGER NOT NULL,
            website TEXT NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE documents (
            application_id INTEGER NOT NULL
              REFERENCES applications(id) ON DELETE CASCADE,
            position INTEGER NOT NULL,
            name TEXT NOT NULL,
            done INTEGER NOT NULL,
            PRIMARY KEY (application_id, position)
          )
        ''');
      },
    );
    return SqliteStore._(db);
  }

  Future<void> close() => _db.close();

  @override
  Future<List<Application>> loadAll() async {
    final rows = await _db.query('applications');
    final documentRows = await _db.query('documents', orderBy: 'position');
    return [
      for (final row in rows)
        Application(
          id: row['id'] as int,
          university: row['university'] as String,
          programme: row['programme'] as String,
          city: row['city'] as String,
          country: row['country'] as String,
          status: ApplicationStatus.values.byName(row['status'] as String),
          tuition: row['tuition'] as int?,
          duration: row['duration'] as String,
          deadline: DateTime.tryParse(row['deadline'] as String? ?? ''),
          scholarshipPercent: row['scholarship_percent'] as int,
          website: row['website'] as String,
          documents: [
            for (final d in documentRows)
              if (d['application_id'] == row['id'])
                DocumentItem(d['name'] as String, done: d['done'] == 1),
          ],
        ),
    ];
  }

  @override
  Future<Application> save(Application application) {
    return _db.transaction((txn) async {
      final values = <String, Object?>{
        'university': application.university,
        'programme': application.programme,
        'city': application.city,
        'country': application.country,
        'status': application.status.name,
        'tuition': application.tuition,
        'duration': application.duration,
        'deadline': application.deadline?.toIso8601String(),
        'scholarship_percent': application.scholarshipPercent,
        'website': application.website,
      };

      var id = application.id;
      if (id == null) {
        id = await txn.insert('applications', values);
      } else {
        await txn.update('applications', values,
            where: 'id = ?', whereArgs: [id]);
      }

      await txn.delete('documents',
          where: 'application_id = ?', whereArgs: [id]);
      for (var i = 0; i < application.documents.length; i++) {
        final document = application.documents[i];
        await txn.insert('documents', {
          'application_id': id,
          'position': i,
          'name': document.name,
          'done': document.done ? 1 : 0,
        });
      }
      return application.copyWith(id: id);
    });
  }

  @override
  Future<void> delete(int id) async {
    await _db.delete('applications', where: 'id = ?', whereArgs: [id]);
  }
}
