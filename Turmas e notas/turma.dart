import 'dart:io';
import 'dart:convert';

import 'aluno.dart';
import 'Nota.dart';

class Turma {
  final List<Aluno> _alunos = [];

  void cadastrarAluno(String nome) {
    _alunos.add(Aluno(nome));
  }

  void lancarNota(int i, Nota n) {
    _alunos[i].notas.add(n);
  }

  void listar() {
    if (_alunos.isEmpty) {
      print("Nenhum aluno cadastrado.");
      return;
    }
    for (int i = 0; i < _alunos.length; i++) {
      print('${i + 1}. ${_alunos[i].Nome}');
      print('Média: ${_alunos[i].mediaNotas.toStringAsFixed(2)}');
      print('');
    }
  }

  void cadastrarNota() {
    stdout.write("Índice do aluno: ");
    int indice = int.parse(stdin.readLineSync() ?? "");

    stdout.write("Valor da nota: ");
    double valor = double.parse(stdin.readLineSync() ?? "");

    stdout.write("Descrição: ");
    String descricao = stdin.readLineSync() ?? "";

    print("1 - Prova");
    print("2 - Trabalho");
    stdout.write("Escolha: ");
    String tipo = stdin.readLineSync() ?? "";

    Nota nota;

    if (tipo == "1") {
      nota = NotaProva(valor, descricao);
    } else {
      nota = NotaTrabalho(valor, descricao);
    }

    lancarNota(indice, nota);

    print("Nota lançada com sucesso!");
  }

  void ListarNotasAluno(int indice) {
    Aluno aluno = _alunos[indice];

    print('Aluno: ${aluno.Nome}');

    for (var nota in aluno.notas) {
      print('Tipo: ${nota.tipo}, Valor: ${nota.valor}, Peso: ${nota.peso}');
    }
    print('Média: ${aluno.mediaNotas.toStringAsFixed(2)}');
  }

  String exportarJson() {
    return jsonEncode(_alunos.map((aluno) => aluno.toMap()).toList());
  }
}
