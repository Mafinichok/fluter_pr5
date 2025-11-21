import 'package:flutter/material.dart';
import '../models/event.dart';
import '../forms/event_card.dart';
import '../forms/add_event_form.dart';

class PlantDetailsScreen extends StatefulWidget {
  @override
  _PlantDetailsScreenState createState() => _PlantDetailsScreenState();
}

class _PlantDetailsScreenState extends State<PlantDetailsScreen> {
  final List<Event> _events = [
    Event(title: 'Полив', description: 'Полили растение (20.09.2024)'),
    Event(title: 'Удобрение', description: 'Внесли подкормку (25.09.2024)'),
  ];

  void _addEvent(String title, String description) {
    if (title.isNotEmpty && description.isNotEmpty) {
      setState(() {
        _events.add(Event(
          title: title,
          description: '$description (${DateTime.now().day}.${DateTime.now().month}.${DateTime.now().year})',
        ));
      });
    }
  }

  void _deleteEvent(int index) {
    setState(() {
      _events.removeAt(index);
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Уход за растением')),
      body: Column(
        children: [
          Expanded(
            child: _events.isEmpty
                ? Center(child: Text('Нет событий'))
                : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: _events.length,
              itemBuilder: (context, index) => EventCard(
                event: _events[index],
                onDelete: () => _deleteEvent(index),
              ),
            ),
          ),
          AddEventForm(onAdd: _addEvent),
        ],
      ),
    );
  }
}