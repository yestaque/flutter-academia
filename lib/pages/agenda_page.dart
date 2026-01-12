import 'package:flutter/material.dart';
import '../models/aula.dart';

class AgendaPage extends StatelessWidget {
  const AgendaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final aulas = [
      Aula(nome: 'Funcional', horario: 'Seg - 19h', professor: 'Ana'),
      Aula(nome: 'Spinning', horario: 'Qua - 20h', professor: 'Carlos'),
      Aula(nome: 'Yoga', horario: 'Sex - 18h', professor: 'Marina'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Agenda')),
      body: ListView.builder(
        itemCount: aulas.length,
        itemBuilder: (context, index) {
          final aula = aulas[index];
          return Card(
            child: ListTile(
              title: Text(aula.nome),
              subtitle: Text('${aula.horario} | Prof: ${aula.professor}'),
              trailing: const Icon(Icons.event_available),
            ),
          );
        },
      ),
    );
  }
}
