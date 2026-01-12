import 'package:flutter/material.dart';
import '../models/progresso.dart';

class EvolucaoPage extends StatelessWidget {
  const EvolucaoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final progresso = [
      Progresso(data: '01/01', peso: 80),
      Progresso(data: '01/02', peso: 78),
      Progresso(data: '01/03', peso: 76),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Evolução')),
      body: ListView.builder(
        itemCount: progresso.length,
        itemBuilder: (context, index) {
          final p = progresso[index];
          return ListTile(
            leading: const Icon(Icons.monitor_weight),
            title: Text('${p.peso} kg'),
            subtitle: Text('Data: ${p.data}'),
          );
        },
      ),
    );
  }
}
