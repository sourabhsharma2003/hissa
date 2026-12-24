import 'package:flutter_test/flutter_test.dart';
import 'package:hissa/src/core/database/local_db.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

const testsql = ''' CREATE TABLE user(
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL
    );
    CREATE TABLE entry(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL,
    userid TEXT NOT NULL,
    earning TEXT NOT NULL,
    FOREIGN KEY (userid) REFERENCES user(id) ON DELETE CASCADE
    )''';
void main() {
  late Database db;
  setUp(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    final database = await AppLocalDatabase.init(
      sql: testsql,
      factory: databaseFactoryFfi,
    );
    db = database.data!;
  });

  tearDown(()async {
    db.close();
  });
  test('db initlization test', () async {
    expect(db, isNotNull);
  });

  test('db inserting and reading test', () async {
    
    final mockuser = {'id': '16gb4', 'name': "saurabh"};
    final insert = await db.insert('user', mockuser);
    expect(insert, 1);
    final data = await db.query('user');
    expect(data[0]['id'], mockuser['id']);
  });

  test('db deleting and pragma test', () async {
    
    final mockuser = {'id': '16gb4', 'name': "saurabh"};
    final mockEntry = {
      'id': '0',
      'username': mockuser['name'],
      'userid': mockuser['id'],
      'earning': '500',
    };
    await db.insert('user', mockuser);
    await db.insert('entry', mockEntry);
    final data = await db.query('entry');
    expect(data.isNotEmpty, true);

    await db.delete('user', where: 'id=?', whereArgs: [mockuser['id']]);
    final refresheddata = await db.query('entry');
    expect(refresheddata.isEmpty, true);
  });
}
