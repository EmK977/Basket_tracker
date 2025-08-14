import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Basket Tracker',
      home: BasketScreen(),
    );
  }
}

class BasketScreen extends StatelessWidget {
  final double monLatitude = 48.856;
  final double monLongitude = 2.323;
  final double terrainLat = 48.8570;
  final double terrainLon = 2.3525;

  double calculerDistance() {
    double diffLatitude = terrainLat - monLatitude;
    double diffLongitude = terrainLon - monLongitude;
    return sqrt(diffLatitude * diffLatitude + diffLongitude * diffLongitude) * 111;
  }

  @override
  Widget build(BuildContext context) {
    double distance = calculerDistance();

    return Scaffold(
      appBar: AppBar(
        title: Text('🏀 Basket Tracker'),
        backgroundColor: Colors.orange,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Bienvenue dans Basket Tracker !',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text(
              'Distance du terrain: ${distance.toStringAsFixed(1)} km',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            SizedBox(height: 30),

            // Bouton Profil
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfilScreen()),
              ),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              child: Text('Profil'),
            ),
            SizedBox(height: 10),

            // Bouton Voir terrains
            ElevatedButton(
              onPressed: () {
                // Ici tu peux ajouter la logique pour voir les terrains
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              child: Text('Voir terrains'),
            ),
            SizedBox(height: 10),

            // Bouton À propos
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AProposScreen()),
              ),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              child: Text('À propos'),
            ),
          ],
        ),
      ),
    );
  }
}

// Écran Profil
class ProfilScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mon Profil'),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Profil Utilisateur', style: TextStyle(fontSize: 24)),
            SizedBox(height: 20),
            Text('Nom: Alex'),
            Text('Terrains visités: 3'),
          ],
        ),
      ),
    );
  }
}

// Écran À propos
class AProposScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('À propos'),
        backgroundColor: Colors.orange,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Basket Tracker v1.0', style: TextStyle(fontSize: 24)),
            SizedBox(height: 20),
            Text('App de géolocalisation'),
            Text('pour terrains de basket'),
          ],
        ),
      ),
    );
  }
}
    