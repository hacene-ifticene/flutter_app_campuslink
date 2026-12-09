import 'package:flutter/material.dart';
import 'models/groupe.dart';
import 'page_details_groupe.dart';
import 'page_ajout_groupe.dart';

class ListGroupes extends StatefulWidget {
  const ListGroupes({super.key});

  @override
  State<ListGroupes> createState() => _ListGroupesState();
}

class _ListGroupesState extends State<ListGroupes> {
  List<Groupe> groupes = [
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
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => DetailsGroupe(groupe: groupe)),
                      );
                    },
                    child: Text("Voir"),
                  ),
                  IconButton(
                    icon: Icon(Icons.edit),
                    onPressed: () async {
                      final groupeModifie = await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AjoutGroupePage(groupe: groupe)),
                      );
                      if (groupeModifie != null) {
                        setState(() {
                          groupes[index] = groupeModifie;
                        });
                      }
                    },
                  ),
                  IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () {
                      setState(() {
                        groupes.removeAt(index);
                      });
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final nouveauGroupe = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AjoutGroupePage()),
          );
          if (nouveauGroupe != null) {
            setState(() {
              groupes.add(nouveauGroupe);
            });
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}