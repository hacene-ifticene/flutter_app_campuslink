import 'package:flutter/material.dart';
import 'models/groupe.dart';

class DetailsGroupe extends StatelessWidget {
  final Groupe groupe;
  const DetailsGroupe({super.key, required this.groupe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(groupe.nom)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Nom : ${groupe.nom}", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text("Description :", style: TextStyle(fontSize: 18)),
            SizedBox(height: 5),
            Text(groupe.description, style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}