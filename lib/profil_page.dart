import 'package:flutter/material.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profil"),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 40,
              child: Text("H.I", style: TextStyle(fontSize: 24)),
            ),
          ),
          SizedBox(height: 10),
          Center(child: Text("Ifticene Hacene", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
          Center(child: Text("ÉTUDIANT")),
          Center(child: Text("Boréal College")),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text("10\nPublications", textAlign: TextAlign.center),
              Text("200\nAbonnés", textAlign: TextAlign.center),
              Text("183\nAbonnements", textAlign: TextAlign.center),
            ],
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () {
                  print("Tu as cliqué sur Suivre.");
                },
                child: Text("Suivre"),
              ),
              ElevatedButton(
                onPressed: () {
                  print("Tu as cliqué sur Envoyer un MSG.");
                },
                child: Text("Envoyer un MSG"),
              ),
            ],
          ),
          SizedBox(height: 16),
          Text("PUBLICATIONS", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text("Hacene Ifticene - ÉTUDIANT", style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("Qui veut joindre a notre équipe pour la révision ce soir"),
            ),
          ),
        ],
      ),
    );
  }
}