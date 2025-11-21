
import 'package:fluter_pr5/widgets/profile_screen.dart';
import 'package:fluter_pr5/widgets/signup_screen.dart';
import 'package:flutter/material.dart';
import 'widgets/login_screen.dart';
import 'widgets/my_plants_screen.dart';
import 'widgets/plant_catalog_screen.dart';
import 'widgets/plant_details_screen.dart';

//aboba 7

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Уход за растениями',
      theme: ThemeData(primarySwatch: Colors.green),
      initialRoute: '/',
      routes: {
        '/': (context) => LoginScreen(),
        '/my_plants': (context) => MyPlantsScreen(),
        '/catalog': (context) => PlantCatalogScreen(),
        '/plant_details': (context) => PlantDetailsScreen(),
        '/signup': (context) => SignupScreen(),
        '/profile': (context) =>ProfileScreen(),
      },
    );
  }
}