import 'exercicio.dart';

class Treino {
  final String nome;
  final String descricao;
  final String imagem;
  final List<Exercicio> exercicios;

  Treino({
    required this.nome,
    required this.descricao,
    required this.imagem,
    required this.exercicios,
  });
}
