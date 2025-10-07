import 'package:flutter/material.dart';

class StaffDetailScreen extends StatelessWidget {
  final Map<String, String> staffMember;

  const StaffDetailScreen({super.key, required this.staffMember});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(staffMember['name']!),
      ),
      body: ListView(
        children: [
          _buildHeader(),
          const SizedBox(height: 24),
          _buildInfoSection(context, title: 'Descripción', content: staffMember['description']!),
          const Divider(height: 40, indent: 16, endIndent: 16),
          _buildInfoSection(context, title: 'Horario de Atención', content: staffMember['schedule']!),
           const Divider(height: 40, indent: 16, endIndent: 16),
          _buildContactSection(context),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        const SizedBox(height: 20),
        CircleAvatar(
          radius: 60,
          backgroundImage: NetworkImage(staffMember['image']!),
        ),
        const SizedBox(height: 16),
        Text(
          staffMember['name']!,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          staffMember['role']!,
          style: TextStyle(fontSize: 16, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildInfoSection(BuildContext context, {required String title, required String content}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: const TextStyle(fontSize: 15, height: 1.5), // Increased line height for readability
          ),
        ],
      ),
    );
  }

    Widget _buildContactSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Contacto',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: const Icon(Icons.phone, color: Colors.green),
              title: const Text('Teléfono'),
              subtitle: Text(staffMember['phone']!),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.copy_all_outlined),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Número copiado al portapapeles')),
                      );
                    },
                    tooltip: 'Copiar',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
