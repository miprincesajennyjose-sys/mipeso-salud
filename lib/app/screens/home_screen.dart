import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MiPeso Salud')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Nueva evaluación',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _MenuCard(
            title: '0 a 2 años',
            subtitle: 'Edad en meses y peso',
            icon: Icons.child_care,
            color: const Color(0xFF1976A3),
            onTap: () {},
          ),
          _MenuCard(
            title: '2 a 10 años',
            subtitle: 'Peso según talla',
            icon: Icons.height,
            color: const Color(0xFF5A9C5A),
            onTap: () {},
          ),
          _MenuCard(
            title: 'Mayores de 10 años',
            subtitle: 'IMC por edad y sexo',
            icon: Icons.monitor_weight,
            color: const Color(0xFFF2A65A),
            onTap: () {},
          ),
          _MenuCard(
            title: 'Embarazada',
            subtitle: 'Ganancia de peso durante la gestación',
            icon: Icons.pregnant_woman,
            color: const Color(0xFFBE5A78),
            onTap: () {},
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.bar_chart),
            label: const Text('Ver estadísticas'),
          ),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.table_view),
            label: const Text('Casos registrados'),
          ),
        ],
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(backgroundColor: color, child: Icon(icon, color: Colors.white)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
