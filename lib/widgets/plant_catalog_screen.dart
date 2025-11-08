import 'package:flutter/material.dart';
import '../models/plant.dart';
import '../forms/catalog_plant_card.dart';
import '../forms/add_catalog_form.dart';

class PlantCatalogScreen extends StatefulWidget {
  @override
  _PlantCatalogScreenState createState() => _PlantCatalogScreenState();
}

class _PlantCatalogScreenState extends State<PlantCatalogScreen> {
  final List<Plant> _plants = [
    Plant(name: 'Роза', description: 'Королева цветов'),
    Plant(name: 'Орхидея', description: 'Тропическая красота'),
  ];

  void _addPlant(String name, String description) {
    if (name.isNotEmpty) {
      setState(() {
        _plants.add(Plant(
          name: name,
          description: description, // description теперь передается
        ));
      });
    }
  }

  final _favorites = <String>[];

  void _toggleFavorite(String name) {
    setState(() {
      _favorites.contains(name) ? _favorites.remove(name) : _favorites.add(name);
    });
  }

  void _deletePlant(int index) {
    setState(() {
      _plants.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Каталог растений')),
      body: Column(
        children: [
          AddCatalogForm(onAdd: _addPlant),
          Expanded(
            child: _plants.isEmpty
                ? Center(child: Text('Каталог пуст'))
                : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: _plants.length,
              itemBuilder: (context, index) => CatalogPlantCard(
                plant: _plants[index],
                isFavorite: _favorites.contains(_plants[index].name),
                onToggleFavorite: () => _toggleFavorite(_plants[index].name),
                onDelete: () => _deletePlant(index),
              ),
            ),
          ),
        ],
      ),
    );
  }
}