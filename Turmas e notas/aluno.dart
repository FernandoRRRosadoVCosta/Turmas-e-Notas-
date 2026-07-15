import 'Nota.dart';

class Aluno {
  String Nome;
  List<Nota> notas;
  Aluno(this.Nome) : notas = [];

  int get totalNotas => notas.length;

  double get mediaNotas {
    if (notas.isEmpty) {
      return 0;
    }
    double soma = 0;
    double somaPesos = 0;
    for (var nota in notas) {
      soma += nota.valor * nota.peso;
      somaPesos += nota.peso;
    }
    return soma / somaPesos;
  }

  Map<String, dynamic> toMap() {
    return {'nome': Nome, 'notas': notas.map((nota) => nota.toMap()).toList()};
  }
}
