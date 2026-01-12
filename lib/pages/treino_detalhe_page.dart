import 'package:flutter/material.dart';
import '../models/treino.dart';

class TreinoDetalhePage extends StatelessWidget {
  final Treino treino;

  const TreinoDetalhePage({super.key, required this.treino});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(treino.nome)),
      body: ListView.builder(
        itemCount: treino.exercicios.length,
        itemBuilder: (context, index) {
          final e = treino.exercicios[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              title: Text(e.nome),
              subtitle: Text('${e.series} séries x ${e.repeticoes} reps'),
            ),
          );
        },
      ),
    );
  }
}
