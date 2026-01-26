import 'package:flutter/material.dart';
import '../models/treino.dart';

class TreinoDetalhePage extends StatelessWidget {
  final Treino treino;

  const TreinoDetalhePage({super.key, required this.treino});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(treino.nome)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              treino.descricao,
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: treino.exercicios.length,
                itemBuilder: (context, index) {
                  final ex = treino.exercicios[index];
                  return ListTile(
                    title: Text(ex.nome),
                    subtitle: Text("${ex.series}x${ex.repeticoes}"),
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
