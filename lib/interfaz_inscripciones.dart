import 'package:flutter/material.dart';

class InterfazInscripciones extends StatefulWidget {
  const InterfazInscripciones({super.key});

  @override
  State<InterfazInscripciones> createState() =>
      _InterfazInscripcionesState();
}

class _InterfazInscripcionesState
    extends State<InterfazInscripciones> {

  List<Map<String, dynamic>> inscripciones = [];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Inscripciones',
        ),
      ),

      body: inscripciones.isEmpty

          ? const Center(
              child: Text(
                'No hay inscripciones',
              ),
            )

          : ListView.builder(

              itemCount: inscripciones.length,

              itemBuilder: (context, index) {

                final estudiante =
                    inscripciones[index];

                return Card(

                  margin: const EdgeInsets.all(10),

                  child: ListTile(

                    title: Text(
                      'Nombre: ${estudiante['nombre']}',
                    ),

                    subtitle: Column(

                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        Text(
                          'Matrícula: ${estudiante['matricula']}',
                        ),

                        Text(
                          'Materia: ${estudiante['materia']}',
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}