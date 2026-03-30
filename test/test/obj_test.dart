import 'package:flutter_test/flutter_test.dart';

abstract class Pessoa {
  late int _id;
  String nome;

  Pessoa(this.nome);

  int get id => _id;

  set id(int id) {
    if (id > 0) {
      _id = id;
    } else {
      throw ArgumentError('Identificador deve ser não negativo.');
    }
  }
}

mixin Ano {
  late int _ano;

  int get ano => _ano;

  set ano(int ano) {
    if (ano > 0) {
      _ano = ano;
    } else {
      throw ArgumentError('Ano deve ser não negativo.');
    }
  }
}

class Aluno extends Pessoa with Ano {
  Aluno(super.nome, int ano) {
    this.ano = ano;
  }
}

class Disciplina {
  String nome;
  Disciplina(this.nome);
}

// 5 - Crie uma classe e um objeto Professor
class Professor extends Pessoa {
  Professor(super.nome);
}

class Turma with Ano {
  Disciplina disciplina;
  // Altere a classe Turma para ter um atributo do tipo Professor (Pessoa) [cite: 10]
  Professor professor;
  final List<Aluno> _alunos = [];

  Turma(this.disciplina, this.professor, int ano) {
    this.ano = ano;
  }

  void matricular(Aluno aluno) {
    if (aluno.ano == ano) {
      _alunos.add(aluno);
    } else {
      throw ArgumentError('Ano deve ser mesmo.');
    }
  }
}

// 6 - Altere a classe Histórico para verificar aprovação [cite: 12]
class Historico extends Turma {
  Map<Aluno, List<double>> notas = {};

  Historico(super.disciplina, super.professor, super.ano);

  @override
  void matricular(Aluno aluno) {
    super.matricular(aluno);
    notas[aluno] = [];
  }

  // Caso o aluno (parâmetro do método) tiver média superior a seis, ele estará aprovado [cite: 13]
  bool isAprovado(Aluno aluno) {
    return media(aluno) > 6.0;
  }

  double media(Aluno aluno) {
    if (notas[aluno] == null || notas[aluno]!.isEmpty) return 0.0;
    double media = 0;
    for (double nota in notas[aluno]!) {
      media += nota;
    }
    media /= notas[aluno]!.length;
    return media;
  }
}

void main() {
  // 7 - Modifique os testes para suportar essas alterações [cite: 15]
  test('Testar matrícula de alunos', () {
    Disciplina disciplina1 = Disciplina('Flutter');
    Professor professor1 = Professor('Walber');
    Historico historico1 = Historico(disciplina1, professor1, 2023);

    // Cadastrar primeiro aluno sem erros [cite: 8]
    Aluno aluno1 = Aluno('Maria', 2023);
    aluno1.id = 1;
    historico1.matricular(aluno1);

    expect(historico1.media(aluno1), 0.0);
    expect(historico1.isAprovado(aluno1), isFalse);

    // Cadastrar segundo aluno com erros [cite: 8]
    Aluno aluno2 = Aluno('Paula', 2022);
    try {
      aluno2.id = 0;
    } catch (error) {
      expect(error, isA<ArgumentError>());
    }
    try {
      historico1.matricular(aluno2);
    } catch (error) {
      expect(error, isA<ArgumentError>());
    }
  });
}
