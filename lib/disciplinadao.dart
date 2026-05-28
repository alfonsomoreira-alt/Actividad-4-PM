import 'database_helper.dart';
import 'disciplina.dart';

class DisciplinaDAO {

  final DatabaseHelper _databaseHelper = DatabaseHelper();

  // INSERT
  Future<void> addDisciplina(Disciplina d) async {

    final db = await _databaseHelper.database;

    await db.insert(
      'disciplina',
      d.toMap(),
    );
  }

  // UPDATE
  Future<void> updateDisciplina(Disciplina d) async {

    final db = await _databaseHelper.database;

    await db.update(
      'disciplina',
      d.toMap(),
      where: 'id = ?',
      whereArgs: [d.id],
    );
  }

  // DELETE
  Future<void> deleteDisciplina(Disciplina d) async {

    final db = await _databaseHelper.database;

    await db.delete(
      'disciplina',
      where: 'id = ?',
      whereArgs: [d.id],
    );
  }

  // SELECT
  Future<List<Disciplina>> getDisciplinas() async {

    final db = await _databaseHelper.database;

    final List<Map<String, dynamic>> maps =
        await db.query('disciplina');

    return List.generate(maps.length, (i) {

      return Disciplina.fromMap(maps[i]);
    });
  }
}