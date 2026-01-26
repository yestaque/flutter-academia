import 'package:flutter/material.dart';

class DietaPage extends StatelessWidget {
  const DietaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dieta')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: const [
            Text(
              'Plano de Dieta Semanal',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),

            // CARD - Segunda
            DietaCard(
              dia: 'Segunda-feira',
              cafe: '1 omelete (2 ovos)\n1 fatia de pão integral\n1 fruta',
              lancheManha: '1 iogurte natural + chia',
              almoco: 'Arroz integral + feijão\nFrango grelhado\nSalada',
              lancheTarde: 'Castanhas + fruta',
              jantar: 'Peixe assado + legumes',
            ),

            // CARD - Terça
            DietaCard(
              dia: 'Terça-feira',
              cafe: 'Tapioca com queijo cottage\nSuco natural',
              lancheManha: '1 maçã',
              almoco: 'Macarrão integral\nCarne magra\nSalada',
              lancheTarde: 'Iogurte grego + aveia',
              jantar: 'Sopa de legumes com frango',
            ),

            // CARD - Quarta
            DietaCard(
              dia: 'Quarta-feira',
              cafe: 'Vitamina de banana com aveia\n1 ovo cozido',
              lancheManha: '1 pera',
              almoco: 'Arroz integral\nCarne magra\nSalada',
              lancheTarde: 'Barra de cereal',
              jantar: 'Omelete com legumes',
            ),

            // CARD - Quinta
            DietaCard(
              dia: 'Quinta-feira',
              cafe: 'Pão integral com atum\n1 fruta',
              lancheManha: 'Iogurte natural',
              almoco: 'Quinoa\nFrango grelhado\nSalada',
              lancheTarde: 'Mix de castanhas',
              jantar: 'Filé de frango + legumes',
            ),

            // CARD - Sexta
            DietaCard(
              dia: 'Sexta-feira',
              cafe: 'Smoothie morango + banana\nAveia',
              lancheManha: '1 banana',
              almoco: 'Arroz integral + feijão\nPeixe grelhado\nSalada',
              lancheTarde: 'Iogurte grego',
              jantar: 'Salada + peito de frango\nBatata doce',
            ),

            // CARD - Sábado
            DietaCard(
              dia: 'Sábado',
              cafe: 'Panqueca de aveia\n1 fruta',
              lancheManha: 'Nozes',
              almoco: 'Frango + legumes\nArroz integral',
              lancheTarde: 'Smoothie verde',
              jantar: 'Omelete com queijo branco\nSalada',
            ),

            // CARD - Domingo
            DietaCard(
              dia: 'Domingo',
              cafe: 'Iogurte com granola\n1 fruta',
              lancheManha: '1 fruta',
              almoco: 'Arroz integral\nCarne magra\nSalada',
              lancheTarde: 'Castanhas + fruta',
              jantar: 'Sopa leve de legumes',
            ),
          ],
        ),
      ),
    );
  }
}

class DietaCard extends StatelessWidget {
  final String dia;
  final String cafe;
  final String lancheManha;
  final String almoco;
  final String lancheTarde;
  final String jantar;

  const DietaCard({
    super.key,
    required this.dia,
    required this.cafe,
    required this.lancheManha,
    required this.almoco,
    required this.lancheTarde,
    required this.jantar,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              dia,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            Text('☀️ Café da manhã:\n$cafe'),
            const SizedBox(height: 8),

            Text('🍎 Lanche da manhã:\n$lancheManha'),
            const SizedBox(height: 8),

            Text('🍽️ Almoço:\n$almoco'),
            const SizedBox(height: 8),

            Text('☕ Lanche da tarde:\n$lancheTarde'),
            const SizedBox(height: 8),

            Text('🌙 Jantar:\n$jantar'),
          ],
        ),
      ),
    );
  }
}
