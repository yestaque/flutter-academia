import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AulasAdminPage extends StatefulWidget {
  const AulasAdminPage({super.key});

  @override
  State<AulasAdminPage> createState() => _AulasAdminPageState();
}

class _AulasAdminPageState extends State<AulasAdminPage> {
  final nomeController = TextEditingController();
  final horarioController = TextEditingController();
  final professorController = TextEditingController();

  void salvarAula() {
    if (nomeController.text.isEmpty) return;

    FirebaseFirestore.instance.collection('aulas').add({
      'nome': nomeController.text,
      'horario': horarioController.text,
      'professor': professorController.text,
      'criadoEm': Timestamp.now(),
    });

    nomeController.clear();
    horarioController.clear();
    professorController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Aulas')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
                controller: nomeController,
                decoration: const InputDecoration(labelText: 'Nome da aula')),
            TextField(
                controller: horarioController,
                decoration: const InputDecoration(labelText: 'Horário')),
            TextField(
                controller: professorController,
                decoration: const InputDecoration(labelText: 'Professor')),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: salvarAula,
              child: const Text('Adicionar Aula'),
            ),
            const Divider(),
            Expanded(
              child: StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection('aulas')
                    .orderBy('criadoEm', descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final aulas = snapshot.data!.docs;

                  return ListView(
                    children: aulas.map((doc) {
                      return ListTile(
                        title: Text(doc['nome']),
                        subtitle:
                            Text('${doc['horario']} - ${doc['professor']}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            FirebaseFirestore.instance
                                .collection('aulas')
                                .doc(doc.id)
                                .delete();
                          },
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
