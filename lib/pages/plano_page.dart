import 'package:flutter/material.dart';
import '../models/plano.dart';

class PlanoPage extends StatelessWidget {
  const PlanoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final plano = Plano(
      nome: 'Plano Mensal',
      valor: 99.90,
      status: 'Ativo',
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Meu Plano')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(plano.nome,
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text('Valor: R\$ ${plano.valor.toStringAsFixed(2)}'),
            Text('Status: ${plano.status}'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Pagar Mensalidade'),
            ),
          ],
        ),
      ),
    );
  }
}
