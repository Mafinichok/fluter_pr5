import 'package:flutter/material.dart';
import '../models/event.dart';

class EventCard extends StatelessWidget {
  final Event event;
  final VoidCallback onDelete;

  const EventCard({
    required this.event,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.event, color: Colors.green),
        title: Text(event.title),
        subtitle: Text(event.description),
        trailing: IconButton(
          icon: Icon(Icons.delete, color: Colors.black),
          onPressed: onDelete,
        ),
      ),
    );
  }
}