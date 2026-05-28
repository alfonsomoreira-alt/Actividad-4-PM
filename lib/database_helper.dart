import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await initDatabase();
    return _database!;
  }

  Future<Database> initDatabase() async {
    String path = join(await getDatabasesPath(), 'atividade4.db');

    return await openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        await criarTabelas(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        await db.execute('DROP TABLE IF EXISTS cursando');
        await db.execute('DROP TABLE IF EXISTS disciplina');
        await db.execute('DROP TABLE IF EXISTS estudante');

        await criarTabelas(db);
      },
    );
  }

  Future<void> criarTabelas(Database db) async {
    await db.execute('''
      CREATE TABLE estudante(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nome TEXT,
        matricula TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE disciplina(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nome TEXT,
        professor TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE cursando(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        estudante_id INTEGER,
        disciplina_id INTEGER,
        FOREIGN KEY(estudante_id) REFERENCES estudante(id),
        FOREIGN KEY(disciplina_id) REFERENCES disciplina(id)
      )
    ''');
  }
}