import 'package:flutter/material.dart';
import 'package:myapp/screens/staff_detail_screen.dart'; // Import the detail screen

class DirectoryScreen extends StatelessWidget {
  const DirectoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Expanded data for the directory, including details for the new screen
    final List<Map<String, String>> staff = [
      {
        'name': 'Juan Pérez',
        'role': 'Conserje Principal',
        'image': 'https://picsum.photos/seed/juan/200',
        'phone': '+1 234 567 8901',
        'schedule': 'Lunes a Viernes, 8:00 AM - 5:00 PM',
        'description': 'Juan ha sido el conserje principal por más de 10 años, asegurando que todas las instalaciones comunes estén en perfecto estado. No dudes en contactarlo para cualquier problema de mantenimiento general.',
      },
      {
        'name': 'María González',
        'role': 'Administradora',
        'image': 'https://picsum.photos/seed/maria/200',
        'phone': '+1 234 567 8902',
        'schedule': 'Lunes a Viernes, 9:00 AM - 6:00 PM',
        'description': 'María se encarga de la gestión administrativa del condominio, incluyendo pagos, reservaciones de áreas comunes y comunicación oficial con los residentes.',
      },
      {
        'name': 'Carlos López',
        'role': 'Seguridad (Día)',
        'image': 'https://picsum.photos/seed/carlos/200',
        'phone': '+1 234 567 8903',
        'schedule': 'Todos los días, 7:00 AM - 7:00 PM',
        'description': 'Carlos es el responsable de la seguridad durante el turno diurno. Monitorea el acceso de visitantes y realiza rondas de vigilancia para garantizar la tranquilidad de todos.',
      },
      {
        'name': 'Ana Martínez',
        'role': 'Seguridad (Noche)',
        'image': 'https://picsum.photos/seed/ana/200',
        'phone': '+1 234 567 8904',
        'schedule': 'Todos los días, 7:00 PM - 7:00 AM',
        'description': 'Ana vigila el condominio durante la noche, asegurando que todo esté en orden mientras los residentes descansan. Es el punto de contacto para cualquier emergencia nocturna.',
      },
      {
        'name': 'Sofía Rodríguez',
        'role': 'Mantenimiento',
        'image': 'https://picsum.photos/seed/sofia/200',
        'phone': '+1 234 567 8905',
        'schedule': 'Lunes a Sábado, 9:00 AM - 4:00 PM',
        'description': 'Sofía se especializa en reparaciones y mantenimiento preventivo de las áreas comunes, como la piscina, el gimnasio y los jardines.',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Directorio del Personal'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
        itemCount: staff.length,
        itemBuilder: (context, index) {
          // Pass the full staff member data to the card builder
          return _buildStaffCard(context, staff[index]);
        },
      ),
    );
  }

  // The function now takes the full map and handles navigation
  Widget _buildStaffCard(BuildContext context, Map<String, String> staffMember) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      elevation: 3,
      child: InkWell( // Wrap with InkWell to make it tappable
        borderRadius: BorderRadius.circular(15.0),
        onTap: () {
          // Navigate to the detail screen on tap
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => StaffDetailScreen(staffMember: staffMember),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundImage: NetworkImage(staffMember['image']!),
                backgroundColor: Colors.grey[200],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      staffMember['name']!,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      staffMember['role']!,
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              // Forward arrow indicates that the item is tappable
              const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}
