import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'alunos_page.dart';
import 'treinos_admin_page.dart';
import 'aulas_admin_page.dart';
import 'admin_login.dart';

class AdminHome extends StatelessWidget {
  const AdminHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin - Academia'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();

              if (!context.mounted) return;

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const AdminLogin()),
              );
            },
          )
        ],
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(20),
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        children: [
          _card(context, 'Alunos', Icons.people, const AlunosPage()),
          _card(context, 'Treinos', Icons.fitness_center,
              const TreinosAdminPage()),
          _card(context, 'Aulas', Icons.event, const AulasAdminPage()),
        ],
      ),
    );
  }

  Widget _card(BuildContext context, String titulo, IconData icon, Widget page) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
      child: Card(
        elevation: 5,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 48),
              const SizedBox(height: 10),
              Text(
                titulo,
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
