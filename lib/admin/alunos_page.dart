import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AlunosPage extends StatelessWidget {
  const AlunosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Alunos')),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('users').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final alunos = snapshot.data!.docs;

          return ListView.builder(
            itemCount: alunos.length,
            itemBuilder: (context, index) {
              final aluno = alunos[index];
              final ativo = aluno['ativo'] ?? false;

              return Card(
                child: ListTile(
                  title: Text(aluno['nome'] ?? 'Sem nome'),
                  subtitle: Text(aluno['plano'] ?? 'Sem plano'),
                  trailing: Switch(
                    value: ativo,
                    onChanged: (value) {
                      FirebaseFirestore.instance
                          .collection('users')
                          .doc(aluno.id)
                          .update({'ativo': value});
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
