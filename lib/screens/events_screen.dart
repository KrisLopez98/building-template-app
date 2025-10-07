import 'package:flutter/material.dart';
import 'package:myapp/utils/mock_data.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Próximos Eventos y Avisos'),
      ),
      body: ListView.builder(
        itemCount: mockEvents.length,
        itemBuilder: (context, index) {
          final event = mockEvents[index];
          return ListTile(
            leading: Icon(event.icon),
            title: Text(event.title),
            subtitle: Text(event.description),
            trailing: Text('${event.date.day}/${event.date.month}'),
          );
        },
      ),
    );
  }
}
