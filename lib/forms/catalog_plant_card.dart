import 'package:flutter/material.dart';
import '../models/plant.dart';

class CatalogPlantCard extends StatelessWidget {
  final Plant plant;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;
  final VoidCallback onDelete;

  const CatalogPlantCard({
    required this.plant,
    required this.isFavorite,
    required this.onToggleFavorite,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isFavorite ? Colors.amber[50] : null,
      child: ListTile(
        leading: Icon(
          Icons.local_florist,
          color: isFavorite ? Colors.amber : Colors.green,
        ),
        title: Text(
          plant.name,
          style: TextStyle(
            color: isFavorite ? Colors.amber[800] : null,
            fontWeight: isFavorite ? FontWeight.bold : null,
          ),
        ),
        subtitle: Text(plant.description ?? ''),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Colors.amber : Colors.grey,
              ),
              onPressed: onToggleFavorite,
            ),
            IconButton(
              icon: Icon(Icons.delete, color: Colors.black),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}