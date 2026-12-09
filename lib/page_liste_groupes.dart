import 'package:flutter/material.dart';
import 'models/groupe.dart';
import 'page_details_groupe.dart';

class ListGroupes extends StatelessWidget {
  const ListGroupes({super.key});

  final List<Groupe> groupes = const [
    Groupe(nom: "TSIQ", description: "Technique des systèmes informatiques"),
    Groupe(nom: "Éducation", description: "Programmes d'éducation"),
    Groupe(nom: "Soins infirmiers", description: "Sciences de la santé"),
    Groupe(nom: "Entrepreneuriat", description: "Affaires et gestion"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Liste de Groupes")),
      body: ListView.builder(
        itemCount: groupes.length,
        itemBuilder: (context, index) {
          final groupe = groupes[index];
          return Card(
            elevation: 3,
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text(groupe.nom, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              subtitle: Text(groupe.description),
              trailing: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => DetailsGroupe(groupe: groupe)),
                  );
                },
                child: Text("Voir"),
              ),
            ),
          );
        },
      ),
    );
  }
}