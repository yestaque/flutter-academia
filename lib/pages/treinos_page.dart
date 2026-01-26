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
        descricao: 'Peito + tríceps',
        imagem: 'assets/images/peito.png',
        exercicios: [
          Exercicio(
            nome: 'Supino Reto',
            series: '4',
            repeticoes: '8-10',
            videoUrl: 'https://www.youtube.com/watch?v=rT7DgCr-3pg',
          ),
          Exercicio(
            nome: 'Supino Inclinado',
            series: '3',
            repeticoes: '10-12',
            videoUrl: 'https://www.youtube.com/watch?v=SrqOu55lrYU',
          ),
          Exercicio(
            nome: 'Crucifixo com Halteres',
            series: '3',
            repeticoes: '12-15',
            videoUrl: 'https://www.youtube.com/watch?v=eozdVDA78K0',
          ),
          Exercicio(
            nome: 'Crossover (Polia)',
            series: '3',
            repeticoes: '12-15',
            videoUrl: 'https://www.youtube.com/watch?v=taI4XduLpTk',
          ),
          Exercicio(
            nome: 'Flexão de Braço',
            series: '3',
            repeticoes: 'Até a falha',
            videoUrl: 'https://www.youtube.com/watch?v=_l3ySVKYVJ8',
          ),
        ],
      ),

      Treino(
        nome: 'Treino B - Pernas',
        descricao: 'Pernas e glúteos',
        imagem: 'assets/images/pernas.png',
        exercicios: [
          Exercicio(
            nome: 'Agachamento Livre',
            series: '4',
            repeticoes: '8-10',
            videoUrl: 'https://www.youtube.com/watch?v=Dy28eq2PjcM',
          ),
          Exercicio(
            nome: 'Leg Press',
            series: '4',
            repeticoes: '10-12',
            videoUrl: 'https://www.youtube.com/watch?v=IZxyjW7MPJQ',
          ),
          Exercicio(
            nome: 'Cadeira Extensora',
            series: '3',
            repeticoes: '12-15',
            videoUrl: 'https://www.youtube.com/watch?v=YyvSfVjQeL0',
          ),
          Exercicio(
            nome: 'Cadeira Flexora',
            series: '3',
            repeticoes: '12-15',
            videoUrl: 'https://www.youtube.com/watch?v=1Tq3QdYUuHs',
          ),
          Exercicio(
            nome: 'Stiff',
            series: '3',
            repeticoes: '10-12',
            videoUrl: 'https://www.youtube.com/watch?v=8KpW9c-4r6U',
          ),
          Exercicio(
            nome: 'Panturrilha no Leg Press',
            series: '4',
            repeticoes: '15-20',
            videoUrl: 'https://www.youtube.com/watch?v=YMmgqO8Jo-k',
          ),
        ],
      ),

      Treino(
        nome: 'Treino C - Costas',
        descricao: 'Costas + bíceps',
        imagem: 'assets/images/costas.png',
        exercicios: [
          Exercicio(
            nome: 'Puxada na Barra Fixa',
            series: '4',
            repeticoes: '6-8',
            videoUrl: 'https://www.youtube.com/watch?v=eGo4IYlbE5g',
          ),
          Exercicio(
            nome: 'Remada Curvada',
            series: '4',
            repeticoes: '8-10',
            videoUrl: 'https://www.youtube.com/watch?v=vT2GjY_Umpw',
          ),
          Exercicio(
            nome: 'Puxada na Polia Alta',
            series: '3',
            repeticoes: '10-12',
            videoUrl: 'https://www.youtube.com/watch?v=CAwf7n6Luuc',
          ),
          Exercicio(
            nome: 'Remada Unilateral com Halteres',
            series: '3',
            repeticoes: '10-12',
            videoUrl: 'https://www.youtube.com/watch?v=pYcpY20QaE8',
          ),
          Exercicio(
            nome: 'Levantamento Terra',
            series: '3',
            repeticoes: '5-6',
            videoUrl: 'https://www.youtube.com/watch?v=op9kVnSso6Q',
          ),
        ],
      ),

      Treino(
        nome: 'Treino D - Ombros',
        descricao: 'Ombros + trapézio',
        imagem: 'assets/images/ombro.png',
        exercicios: [
          Exercicio(
            nome: 'Desenvolvimento com Halteres',
            series: '4',
            repeticoes: '8-10',
            videoUrl: 'https://www.youtube.com/watch?v=B-aVuyhvLHU',
          ),
          Exercicio(
            nome: 'Elevação Lateral',
            series: '3',
            repeticoes: '12-15',
            videoUrl: 'https://www.youtube.com/watch?v=3VcKaXpzqRo',
          ),
          Exercicio(
            nome: 'Elevação Frontal',
            series: '3',
            repeticoes: '12-15',
            videoUrl: 'https://www.youtube.com/watch?v=-t7fuZ0KhDA',
          ),
          Exercicio(
            nome: 'Remada Alta',
            series: '3',
            repeticoes: '10-12',
            videoUrl: 'https://www.youtube.com/watch?v=Z2n58m2i4jg',
          ),
        ],
      ),

      Treino(
        nome: 'Treino E - Bíceps',
        descricao: 'Bíceps e antebraço',
        imagem: 'assets/images/biceps.png',
        exercicios: [
          Exercicio(
            nome: 'Rosca Direta',
            series: '4',
            repeticoes: '8-10',
            videoUrl: 'https://www.youtube.com/watch?v=ykJmrZ5v0Oo',
          ),
          Exercicio(
            nome: 'Rosca Alternada',
            series: '3',
            repeticoes: '10-12',
            videoUrl: 'https://www.youtube.com/watch?v=soxrZlIl35U',
          ),
          Exercicio(
            nome: 'Rosca Martelo',
            series: '3',
            repeticoes: '10-12',
            videoUrl: 'https://www.youtube.com/watch?v=zC3nLlEvin4',
          ),
          Exercicio(
            nome: 'Rosca Concentrada',
            series: '3',
            repeticoes: '10-12',
            videoUrl: 'https://www.youtube.com/watch?v=9ZfN4fP6l0Y',
          ),
        ],
      ),

      Treino(
        nome: 'Treino F - Tríceps',
        descricao: 'Tríceps',
        imagem: 'assets/images/triceps.png',
        exercicios: [
          Exercicio(
            nome: 'Tríceps na Polia Alta',
            series: '4',
            repeticoes: '10-12',
            videoUrl: 'https://www.youtube.com/watch?v=2-LAMcpzODU',
          ),
          Exercicio(
            nome: 'Tríceps Testa',
            series: '3',
            repeticoes: '10-12',
            videoUrl: 'https://www.youtube.com/watch?v=d_KZxkY_0cM',
          ),
          Exercicio(
            nome: 'Mergulho no Banco',
            series: '3',
            repeticoes: 'Até a falha',
            videoUrl: 'https://www.youtube.com/watch?v=6kALZikXxLc',
          ),
          Exercicio(
            nome: 'Tríceps Coice',
            series: '3',
            repeticoes: '12-15',
            videoUrl: 'https://www.youtube.com/watch?v=QkQ6O5RZV1E',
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
                  builder: (_) => TreinoDetalhePage(treino: treinos[index]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
