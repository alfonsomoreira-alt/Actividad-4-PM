class Estudiante {

  int? id;
  String nome;
  String matricula;

  Estudiante({
    this.id,
    required this.nome,
    required this.matricula,
  });

  Map<String, dynamic> toMap() {

    return {
      'id': id,
      'nome': nome,
      'matricula': matricula,
    };
  }

  factory Estudiante.fromMap(Map<String, dynamic> map) {

    return Estudiante(
      id: map['id'],
      nome: map['nome'],
      matricula: map['matricula'],
    );
  }
}
