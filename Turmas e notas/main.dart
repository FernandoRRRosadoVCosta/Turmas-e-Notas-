import 'turma.dart';
import 'dart:io';

void main() {
  Turma turma = Turma();
  while (true) {
    print("1 - Cadastrar Aluno");
    print("2 - Lançar Nota");
    print("3 - Listar Alunos");
    print("4 - Listar Notas de um Aluno");
    print("5 - Exportar JSON");
    print("6 - Sair");
    stdout.write("Escolha uma opção: ");
    String opcao = stdin.readLineSync() ?? "";

    switch (opcao) {
      case "1":
        stdout.write("Nome do aluno: ");
        String nome = stdin.readLineSync() ?? "";
        turma.cadastrarAluno(nome);
        print("Aluno cadastrado com sucesso!");
        break;

      case "2":
        turma.cadastrarNota();
        break;

      case "3":
        turma.listar();
        break;

      case "4":
        stdout.write("Índice do aluno: ");
        int indice = int.parse(stdin.readLineSync() ?? "");
        turma.ListarNotasAluno(indice);
        break;

      case "5":
        print(turma.exportarJson());
        break;

      case "6":
        return;
      default:
        print("Opção inválida!");
    }
  }
  // turma.cadastrarAluno("João");
  // turma.lancarNota(0,  NotaProva(8.5, "Prova 1"));
  //turma.lancarNota(0, NotaTrabalho(9.0, "Trabalho 45"));
  //print(turma.exportarJson());
}
