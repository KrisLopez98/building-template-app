import 'package:flutter/material.dart';
import 'package:myapp/models/community_event.dart';
import 'package:myapp/models/staff_member.dart';

final List<CommunityEvent> mockEvents = [
  CommunityEvent(
    title: 'Reunión de la Junta',
    description: 'Discusión de los presupuestos trimestrales.',
    date: DateTime.now().add(const Duration(days: 5)),
    icon: Icons.group,
  ),
  CommunityEvent(
    title: 'Mantenimiento de la Piscina',
    description: 'La piscina estará cerrada por mantenimiento.',
    date: DateTime.now().add(const Duration(days: 10)),
    icon: Icons.pool,
  ),
  CommunityEvent(
    title: 'Limpieza de Fachadas',
    description: 'Limpieza profunda de las fachadas del edificio.',
    date: DateTime.now().add(const Duration(days: 15)),
    icon: Icons.cleaning_services,
  ),
];

final List<StaffMember> mockStaff = [
  StaffMember(
    name: 'Juan Pérez',
    role: 'Administración',
    phone: '123-456-7890',
    icon: Icons.admin_panel_settings,
  ),
  StaffMember(
    name: 'Ana Gómez',
    role: 'Seguridad',
    phone: '098-765-4321',
    icon: Icons.security,
  ),
  StaffMember(
    name: 'Carlos Ruiz',
    role: 'Plomero',
    phone: '555-555-5555',
    icon: Icons.plumbing,
  ),
  StaffMember(
    name: 'Luisa Fernández',
    role: 'Electricista',
    phone: '444-444-4444',
    icon: Icons.electrical_services,
  ),
];

const String mockRules = '''
1.  Mantener las áreas comunes limpias.
2.  No hacer ruidos molestos después de las 10 PM.
3.  Respetar las normas de uso de la piscina.
4.  Estacionar los vehículos en las zonas designadas.
5.  Notificar a la administración sobre cualquier desperfecto.
''';

final List<String> mockGalleryImages = [
  'https://images.pexels.com/photos/258154/pexels-photo-258154.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',
  'https://images.pexels.com/photos/164595/pexels-photo-164595.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',
  'https://images.pexels.com/photos/271624/pexels-photo-271624.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',
  'https://images.pexels.com/photos/534151/pexels-photo-534151.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',
];
