import 'database_helper.dart';
import 'cursando.dart';

class CursandoDAO {

  final DatabaseHelper _databaseHelper = DatabaseHelper();

  // INSERT
  Future<void> addCursando(Cursando c) async {

    final db = await _databaseHelper.database;

    await db.insert(
      'cursando',
      c.toMap(),
    );
  }

  // DELETE
  Future<void> deleteCursando(int id) async {

    final db = await _databaseHelper.database;

    await db.delete(
      'cursando',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // JOIN
  Future<List<Map<String, dynamic>>> getCursando() async {

    final db = await _databaseHelper.database;

    return await db.rawQuery('''
      SELECT
        cursando.id,
        estudante.nome AS estudante,
        disciplina.nome AS disciplina,
        disciplina.professor AS professor
      FROM cursando
      INNER JOIN estudante
      ON cursando.estudante_id = estudante.id
      INNER JOIN disciplina
      ON cursando.disciplina_id = disciplina.id
    ''');
  }
}