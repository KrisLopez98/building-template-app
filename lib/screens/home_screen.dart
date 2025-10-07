import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio'),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 20),
          _buildSectionTitle(context, 'Próximos Eventos'),
          _buildEventsCarousel(),
          const SizedBox(height: 20),
          _buildSectionTitle(context, 'Reglamento del Condominio'),
          _buildRulesSection(),
          const SizedBox(height: 20), // Add some space at the bottom
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildEventsCarousel() {
    final List<Map<String, String>> events = [
      {'title': 'Noche de Cine', 'date': '25 de Dic', 'image': 'https://picsum.photos/seed/event1/800/600'},
      {'title': 'Yoga Matutino', 'date': '28 de Dic', 'image': 'https://picsum.photos/seed/event2/800/600'},
      {'title': 'Reunión Vecinal', 'date': '30 de Dic', 'image': 'https://picsum.photos/seed/event3/800/600'},
      {'title': 'Parrillada Fin de Año', 'date': '31 de Dic', 'image': 'https://picsum.photos/seed/event4/800/600'},
    ];

    return SizedBox(
      height: 280, // Increased height for a larger carousel
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        itemCount: events.length,
        itemBuilder: (context, index) {
          return _buildEventCard(context, events[index]);
        },
      ),
    );
  }

  Widget _buildEventCard(BuildContext context, Map<String, String> event) {
    return Container(
      width: 300, // Increased width for better proportions
      margin: const EdgeInsets.only(right: 16.0),
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
        elevation: 4,
        child: Stack(
          children: [
            Image.network(
              event['image']!,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  // ignore: deprecated_member_use
                  colors: [Colors.black.withOpacity(0.7), Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
            ),
            Positioned(
              bottom: 10,
              left: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event['title']!,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  Text(
                    event['date']!,
                    style: const TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // This function now returns a GridView of rule cards.
  Widget _buildRulesSection() {
    final List<Map<String, dynamic>> rules = [
      {'icon': Icons.schedule, 'title': 'Horario de Silencio'},
      {'icon': Icons.pool, 'title': 'Uso de la Piscina'},
      {'icon': Icons.pets, 'title': 'Mascotas'},
      {'icon': Icons.local_parking, 'title': 'Estacionamiento'},
    ];

    return GridView.count(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      crossAxisCount: 2, // 2 columns for the grid
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      shrinkWrap: true, // Important for nesting in a ListView
      physics: const NeverScrollableScrollPhysics(), // Disable GridView's scrolling
      children: rules.map((rule) {
        return _buildRuleCard(rule['icon'] as IconData, rule['title'] as String);
      }).toList(),
    );
  }

  // This card is now designed for a grid layout.
  Widget _buildRuleCard(IconData icon, String title) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      elevation: 2,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(15.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.deepPurple),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
