import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  final String tableName = "Notes";
  final String col1 = "id";
  final String col2 = "title";
  final String col3 = "desc";

  // initialize database
  DbHelper._();

  static final getInstance = DbHelper._();

  Database? myDb;

  // get Db
  Future<Database> getDb() async {
    myDb ??= await openDb();
    return myDb!;
  }

  // Open Db if not available then create new db
  openDb() async {
    Directory appDir = await getApplicationDocumentsDirectory();
    String dbPath = join(appDir.path, "Notes_DB.db");
    return await openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) {
        db.execute(
          "Create Table $tableName ($col1 INTEGER PRIMARY KEY autoincrement , $col2 Text , $col3 Text)",
        );
      },
    );
  }

  // queries

  //fetch
  Future<List<Map<String, dynamic>>> getAllData() async {
    final db = await getDb();
    List<Map<String, dynamic>> data = await db.query(tableName);
    return data;
  }

  //insertion
  Future<bool> addNote({required String title, required String desc}) async {
    final db = await getDb();
    int rowsEffected = await db.insert(tableName, {col2: title, col3: desc});
    return rowsEffected > 0;
  }

  //updation
  Future<bool> updateNote({
    required int id,
    required String title,
    required String desc,
  }) async {
    final db = await getDb();
    int rowsEffected = await db.update(tableName, {
      col2: title,
      col3: desc,
    }, where: "$col1 = $id");
    return rowsEffected > 0;
  }

  //deletion
  Future<bool> deleteNote({required int id}) async {
    final db = await getDb();
    int rowsEffected = await db.delete(tableName, where: "$col1 = $id");
    return rowsEffected > 0;
  }
}
