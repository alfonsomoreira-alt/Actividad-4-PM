import 'package:flutter/material.dart';
import 'disciplina.dart';
import 'disciplinadao.dart';

class PantallaMaterias extends StatefulWidget {
  const PantallaMaterias({super.key});

  @override
  State<PantallaMaterias> createState() => _PantallaMateriasState();
}

class _PantallaMateriasState extends State<PantallaMaterias> {

  final DisciplinaDAO disciplinaDAO = DisciplinaDAO();

  final TextEditingController nombreController =
      TextEditingController();

  final TextEditingController profesorController =
      TextEditingController();

  List<Disciplina> materias = [];

  @override
  void initState() {

    super.initState();

    cargarMaterias();
  }

  void cargarMaterias() async {

    final lista =
        await disciplinaDAO.getDisciplinas();

    setState(() {

      materias = lista;
    });
  }

  void guardarMateria() async {

    if (nombreController.text.isEmpty ||
        profesorController.text.isEmpty) {

      return;
    }

    Disciplina materia = Disciplina(
      nome: nombreController.text,
      professor: profesorController.text,
    );

    await disciplinaDAO.addDisciplina(materia);

    nombreController.clear();
    profesorController.clear();

    cargarMaterias();
  }

  void eliminarMateria(Disciplina materia) async {

    await disciplinaDAO.deleteDisciplina(materia);

    cargarMaterias();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Materias'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            TextField(
              controller: nombreController,

              decoration: const InputDecoration(
                labelText: 'Nombre de la materia',
              ),
            ),

            TextField(
              controller: profesorController,

              decoration: const InputDecoration(
                labelText: 'Profesor',
              ),
            ),

            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: guardarMateria,

              child: const Text(
                'Guardar materia',
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: ListView.builder(

                itemCount: materias.length,

                itemBuilder: (context, index) {

                  final materia = materias[index];

                  return Card(
                    child: ListTile(

                      title: Text(materia.nome),

                      subtitle: Text(
                        'Profesor: ${materia.professor}',
                      ),

                      trailing: IconButton(
                        icon: const Icon(Icons.delete),

                        onPressed: () {

                          eliminarMateria(materia);
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}