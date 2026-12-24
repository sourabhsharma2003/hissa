import 'package:hissa/src/core/result_wrapper/result_wrapper.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

abstract class AppLocalDatabase {
  static Database? database;
  static Future<Result<Database>> init({
    DatabaseFactory? factory,
    required String sql,
  }) async {
    try {
      final folderpath = await getDatabasesPath();
      final path = join(folderpath, 'local_db');

      database = factory == null
          ? await openDatabase(
              path,
              version: 1,
              onConfigure: (db) async {
                await db.execute('Pragma foreign_keys = ON');
              },
              onCreate: (db, version) async {
                await db.execute(sql);
              },
            )
          : await factory.openDatabase(
             inMemoryDatabasePath,
              options: OpenDatabaseOptions(
                version: 1,
                onConfigure: (db) async {
                  await db.execute('Pragma foreign_keys = ON');
                },
                onCreate: (db, version) async {
                  await db.execute(sql);
                },
              ),
            );
      return Result.success(database);
    } catch (e) {
      return Result.failure(e.toString());
    }
  }
}
