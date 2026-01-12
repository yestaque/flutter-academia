import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TreinosAdminPage extends StatefulWidget {
  const TreinosAdminPage({super.key});

  @override
  State<TreinosAdminPage> createState() => _TreinosAdminPageState();
}

class _TreinosAdminPageState extends State<TreinosAdminPage> {
  final nomeController = TextEditingController();

  void salvarTreino() {
    if (nomeController.text.isEmpty) return;

    FirebaseFirestore.instance.collection('treinos').add({
      'nome': nomeController.text,
      'criadoEm': Timestamp.now(),
    });

    nomeController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Treinos')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nomeController,
              decoration: const InputDecoration(labelText: 'Nome do treino'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: salvarTreino,
              child: const Text('Adicionar Treino'),
            ),
            const Divider(),
            Expanded(
              child: StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection('treinos')
                    .orderBy('criadoEm', descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final treinos = snapshot.data!.docs;

                  return ListView(
                    children: treinos.map((doc) {
                      return ListTile(
                        title: Text(doc['nome']),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            FirebaseFirestore.instance
                                .collection('treinos')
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
