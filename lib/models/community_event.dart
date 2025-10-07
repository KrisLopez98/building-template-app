import 'package:flutter/material.dart';

class CommunityEvent {
  final String title;
  final String description;
  final DateTime date;
  final IconData icon;

  CommunityEvent({
    required this.title,
    required this.description,
    required this.date,
    required this.icon,
  });
}
