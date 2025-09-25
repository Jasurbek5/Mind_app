import 'package:exa_app/3_dars/data/model/mind_model.dart';
//import 'package:provider/provider.dart';
import 'package:sqflite/sqflite.dart';

class LocalDatabase {
  // Define your local database service methods here
  Database? database;
  String tableName = 'minds';

  LocalDatabase();

  Future<Database> getDb() async {
    if (database == null) {
      database = await createDatabase();
      return database!;
    }
    return database!;
  }

  Future<Database> createDatabase() async {
    String databasePath = await getDatabasesPath();
    String dbPath = '$databasePath/minds.db';

    var database = await openDatabase(dbPath, version: 1, onCreate: populateDb);
    return database;
  }

  Future<void> populateDb(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tableName (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        mind TEXT,
        author TEXT
      )
    ''');
  }

  Future addMind(MindModel mind) async {
    Database database = await getDb();
    await database.insert(tableName, mind.toJson());
  }

  Future deleteMind(int id) async {
    Database database = await getDb();
    await database.delete(tableName, where: "id = ?", whereArgs: [id]);
  }

  Future<List<Map<String, dynamic>>> getMinds() async {
    Database db = await getDb();
    var result = await db.query(tableName); // barcha ustunlar
    return result.toList();
  }

  Future editMind(MindModel mind) async {
    Database db = await getDb();
    await db.update(
      tableName,
      mind.toJson(),
      where: "id = ?",
      whereArgs: [mind.id],
    );
  }
}
