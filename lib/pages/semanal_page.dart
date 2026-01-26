import 'package:flutter/material.dart';
import '../models/treino.dart';
import '../models/exercicio.dart';
import 'treino_detalhe_page.dart';

class SemanalPage extends StatefulWidget {
  const SemanalPage({super.key});

  @override
  State<SemanalPage> createState() => _SemanalPageState();
}

class _SemanalPageState extends State<SemanalPage> {
  final treinos = [
    Treino(
      nome: "Segunda",
      descricao: "Peito + Tríceps",
      imagem: "assets/images/peito.jpg",
      exercicios: [
        Exercicio(nome: "Supino", series: "4", repeticoes: "10", videoUrl: ""),
        Exercicio(nome: "Crucifixo", series: "3", repeticoes: "12", videoUrl: ""),
        Exercicio(nome: "Tríceps testa", series: "3", repeticoes: "12", videoUrl: ""),
      ],
    ),
    Treino(
      nome: "Terça",
      descricao: "Costas + Bíceps",
      imagem: "assets/images/costas.jpg",
      exercicios: [
        Exercicio(nome: "Puxada", series: "4", repeticoes: "10", videoUrl: ""),
        Exercicio(nome: "Remada", series: "4", repeticoes: "10", videoUrl: ""),
        Exercicio(nome: "Rosca direta", series: "3", repeticoes: "12", videoUrl: ""),
      ],
    ),
    Treino(
      nome: "Quarta",
      descricao: "Pernas",
      imagem: "assets/images/pernas.jpg",
      exercicios: [
        Exercicio(nome: "Agachamento", series: "4", repeticoes: "10", videoUrl: ""),
        Exercicio(nome: "Leg Press", series: "3", repeticoes: "12", videoUrl: ""),
        Exercicio(nome: "Cadeira extensora", series: "3", repeticoes: "12", videoUrl: ""),
      ],
    ),
    Treino(
      nome: "Quinta",
      descricao: "Ombro + Abdômen",
      imagem: "assets/images/ombro.png",
      exercicios: [
        Exercicio(nome: "Desenvolvimento", series: "4", repeticoes: "10", videoUrl: ""),
        Exercicio(nome: "Elevação lateral", series: "3", repeticoes: "12", videoUrl: ""),
        Exercicio(nome: "Prancha", series: "3", repeticoes: "1 min", videoUrl: ""),
      ],
    ),
    Treino(
      nome: "Sexta",
      descricao: "Full Body",
      imagem: "assets/images/fullbody.png",
      exercicios: [
        Exercicio(nome: "Levantamento terra", series: "4", repeticoes: "8", videoUrl: ""),
        Exercicio(nome: "Supino", series: "4", repeticoes: "10", videoUrl: ""),
        Exercicio(nome: "Agachamento", series: "4", repeticoes: "10", videoUrl: ""),
      ],
    ),
    Treino(
      nome: "Sábado",
      descricao: "Cardio + Alongamento",
      imagem: "assets/images/cardio.png",
      exercicios: [
        Exercicio(nome: "Corrida", series: "1", repeticoes: "30 min", videoUrl: ""),
        Exercicio(nome: "Alongamento", series: "1", repeticoes: "15 min", videoUrl: ""),
      ],
    ),
    Treino(
      nome: "Domingo",
      descricao: "Descanso ativo",
      imagem: "assets/images/descanso.png",
      exercicios: [
        Exercicio(nome: "Caminhada leve", series: "1", repeticoes: "20 min", videoUrl: ""),
      ],
    ),
  ];

  final Map<String, bool> concluido = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Treino Semanal')),
      body: ListView.builder(
        itemCount: treinos.length,
        itemBuilder: (context, index) {
          final treino = treinos[index];
          final isDone = concluido[treino.nome] ?? false;

          return Card(
            margin: const EdgeInsets.all(12),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              leading: Image.asset(
                treino.imagem,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
              title: Text(treino.nome),
              subtitle: Text(treino.descricao),
              trailing: IconButton(
                icon: Icon(
                  isDone ? Icons.check_circle : Icons.circle_outlined,
                  color: isDone ? Colors.green : Colors.grey,
                ),
                onPressed: () {
                  setState(() {
                    concluido[treino.nome] = !isDone;
                  });
                },
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TreinoDetalhePage(treino: treino),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
