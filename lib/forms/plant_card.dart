import 'package:flutter/material.dart';
import '../models/plant.dart';

class PlantCard extends StatelessWidget {
  final Plant plant;
  final VoidCallback onDelete;
  final VoidCallback onTap;

  const PlantCard({
    required this.plant,
    required this.onDelete,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.eco, color: Colors.green),
        title: Text(plant.name),
        subtitle: plant.description != null
            ? Text(plant.description!)
            : null,
        trailing: IconButton(
          icon: Icon(Icons.delete, color: Colors.black),
          onPressed: onDelete,
        ),
        onTap: onTap,
      ),
    );
  }
}