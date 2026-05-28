import 'package:flutter/material.dart';

import 'estudiante.dart';
import 'estudiantedao.dart';
import 'interfaz_diciplina.dart';

class Interfaz extends StatefulWidget {
  const Interfaz({super.key});

  @override
  State<Interfaz> createState() => _InterfazState();
}

class _InterfazState extends State<Interfaz> {

  final EstudianteDAO dao = EstudianteDAO();

  final TextEditingController nomeController =
      TextEditingController();

  final TextEditingController matriculaController =
      TextEditingController();

  List<Estudiante> lista = [];

  @override
  void initState() {

    super.initState();

    carregarEstudiantes();
  }

  Future<void> carregarEstudiantes() async {

    final dados =
        await dao.getEstudiantes();

    if (!mounted) return;

    setState(() {

      lista = dados;
    });
  }

  Future<void> adicionarEstudiante() async {

    if (nomeController.text.trim().isEmpty ||
        matriculaController.text.trim().isEmpty) {

      return;
    }

    Estudiante e = Estudiante(
      nome: nomeController.text.trim(),
      matricula: matriculaController.text.trim(),
    );

    await dao.addEstudiante(e);

    nomeController.clear();
    matriculaController.clear();

    if (!mounted) return;

    FocusScope.of(context).unfocus();

    await carregarEstudiantes();
  }

  Future<void> excluirEstudiante(
      Estudiante e) async {

    await dao.deleteEstudiante(e);

    await carregarEstudiantes();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      resizeToAvoidBottomInset: true,

      appBar: AppBar(
        title: const Text(
          'CRUD Estudiante',
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            TextField(
              controller: nomeController,

              decoration: const InputDecoration(
                labelText: 'Nome',
              ),
            ),

            TextField(
              controller: matriculaController,

              decoration: const InputDecoration(
                labelText: 'Matrícula',
              ),

              keyboardType:
                  TextInputType.number,
            ),

            const SizedBox(height: 10),

            ElevatedButton(

              onPressed: () async {

                await adicionarEstudiante();
              },

              child: const Text(
                'Adicionar',
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(

              onPressed: () {

                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder: (context) =>
                        const PantallaMaterias(),
                  ),
                );
              },

              child: const Text(
                'Materias',
              ),
            ),

            const SizedBox(height: 20),

            Expanded(

              child: lista.isEmpty

                  ? const Center(
                      child: Text(
                        'Nenhum estudante cadastrado',
                      ),
                    )

                  : ListView.builder(

                      itemCount: lista.length,

                      itemBuilder: (
                        context,
                        index,
                      ) {

                        Estudiante e =
                            lista[index];

                        return Card(

                          child: ListTile(

                            title: Text(e.nome),

                            subtitle: Text(
                              'Matrícula: ${e.matricula}',
                            ),

                            trailing: IconButton(

                              icon: const Icon(
                                Icons.delete,
                              ),

                              onPressed: () async {

                                await excluirEstudiante(e);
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