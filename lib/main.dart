import 'package:fluter_pr5/widgets/profile_screen.dart';
import 'package:flutter/material.dart';
import 'widgets/login_screen.dart';
import 'widgets/my_plants_screen.dart';
import 'widgets/plant_catalog_screen.dart';
import 'widgets/plant_details_screen.dart';

//aboba 6

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Уход за растениями',
      theme: ThemeData(primarySwatch: Colors.green),
      home: LoginScreen(),
      routes: {
        '/my_plants': (context) => MyPlantsScreen(),
        '/catalog': (context) => PlantCatalogScreen(),
        '/plant_details': (context) => PlantDetailsScreen(),
        '/profile': (context) => ProfileScreen(),
      },
    );
  }
}