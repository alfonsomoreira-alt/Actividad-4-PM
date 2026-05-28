import 'database_helper.dart';
import 'estudiante.dart';

class EstudianteDAO {
  final DatabaseHelper _databaseHelper = DatabaseHelper();

  Future<void> addEstudiante(Estudiante e) async {
    final db = await _databaseHelper.database;

    await db.insert(
      'estudante',
      e.toMap(),
    );
  }

  Future<void> updateEstudiante(Estudiante e) async {
    final db = await _databaseHelper.database;

    await db.update(
      'estudante',
      e.toMap(),
      where: 'id = ?',
      whereArgs: [e.id],
    );
  }

  Future<void> deleteEstudiante(Estudiante e) async {
    final db = await _databaseHelper.database;

    await db.delete(
      'estudante',
      where: 'id = ?',
      whereArgs: [e.id],
    );
  }

  Future<List<Estudiante>> getEstudiantes() async {
    final db = await _databaseHelper.database;

    final List<Map<String, dynamic>> maps =
        await db.query('estudante');

    return List.generate(maps.length, (i) {
      return Estudiante.fromMap(maps[i]);
    });
  }
}