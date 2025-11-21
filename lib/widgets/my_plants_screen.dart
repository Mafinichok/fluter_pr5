import 'package:fluter_pr5/widgets/profile_screen.dart';
import 'package:flutter/material.dart';
import '../models/plant.dart';
import '../forms/plant_card.dart';
import '../forms/add_plant_form.dart';

class MyPlantsScreen extends StatefulWidget {
  @override
  _MyPlantsScreenState createState() => _MyPlantsScreenState();
}

class _MyPlantsScreenState extends State<MyPlantsScreen> {
  final List<Plant> _plants = [
    Plant(name: 'Фикус'),
    Plant(name: 'Кактус'),
  ];
  final _nameController = TextEditingController();
  void _addPlant() {
    if (_nameController.text.isNotEmpty) {
      setState(() {
        _plants.add(Plant(
          name: _nameController.text,
        ));
      });
      _nameController.clear();
    }
  }

  void _deletePlant(int index) {
    setState(() {
      _plants.removeAt(index);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Мои растения')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: _plants.length,
              itemBuilder: (context, index) => PlantCard(
                plant: _plants[index],
                onDelete: () => _deletePlant(index),
                onTap: () => Navigator.pushNamed(context, '/plant_details'),
              ),
            ),
          ),
          AddPlantForm(
            nameController: _nameController,
            onAdd: _addPlant,
            onCatalog: () => Navigator.pushNamed(context, '/catalog'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            ),
            child: const Text('Перейти в профиль'),
          ),
        ],
      ),
    );
  }
}