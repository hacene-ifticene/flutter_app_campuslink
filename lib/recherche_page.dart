import 'package:flutter/material.dart';

class RecherchePage extends StatelessWidget {
  const RecherchePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Recherche"),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          TextField(
            decoration: InputDecoration(hintText: "Taper ici"),
          ),
          SizedBox(height: 16),
          Text("Tous   Étudiants   Sections", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          SizedBox(height: 16),
          Card(
            child: ListTile(
              title: Text("Younes Boukouchi - PROF"),
              subtitle: Text("Professeur • TSIQ"),
            ),
          ),
          Card(
            child: ListTile(
              title: Text("Hacene Ifticene - ÉTUDIANT"),
              subtitle: Text("Étudiant • TSIQ"),
            ),
          ),
          Card(
            child: ListTile(
              title: Text("Amirouche Lounaci - ÉTUDIANT"),
              subtitle: Text("Étudiant • TSIQ"),
            ),
          ),
          Card(
            child: ListTile(
              title: Text("TSIQ"),
              subtitle: Text("Section • Techniques des systèmes informatiques"),
            ),
          ),
        ],
      ),
    );
  }
}