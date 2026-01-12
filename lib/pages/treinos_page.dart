import 'package:flutter/material.dart';
import '../models/treino.dart';
import '../models/exercicio.dart';
import 'treino_detalhe_page.dart';

class TreinosPage extends StatelessWidget {
  const TreinosPage({super.key});

  @override
  Widget build(BuildContext context) {
    final treinos = [
      Treino(
        nome: 'Treino A - Peito',
        exercicios: [
          Exercicio(
            nome: 'Supino Reto',
            series: '3',
            repeticoes: '10',
            videoUrl: 'https://www.youtube.com/watch?v=rT7DgCr-3pg',
          ),
          Exercicio(
            nome: 'Crucifixo',
            series: '3',
            repeticoes: '12',
            videoUrl: 'https://www.youtube.com/watch?v=eozdVDA78K0',
          ),
        ],
      ),
      Treino(
        nome: 'Treino B - Pernas',
        exercicios: [
          Exercicio(
            nome: 'Agachamento',
            series: '4',
            repeticoes: '10',
            videoUrl: 'https://www.youtube.com/watch?v=Dy28eq2PjcM',
          ),
          Exercicio(
            nome: 'Leg Press',
            series: '3',
            repeticoes: '12',
            videoUrl: 'https://www.youtube.com/watch?v=IZxyjW7MPJQ',
          ),
        ],
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Treinos')),
      body: ListView.builder(
        itemCount: treinos.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(treinos[index].nome),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      TreinoDetalhePage(treino: treinos[index]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
