import 'package:flutter/material.dart';

class AccueilPage extends StatelessWidget {
  const AccueilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("CampusLink Boréal"),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        children: [
          Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text("Younes Boukouchi - PROF", style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("Rappel : Test Quiz pour la semaine prochaine"),
            ),
          ),
          Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text("Hacene Ifticene - ÉTUDIANT", style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("Qui veut joindre a notre équipe pour la révision ce soir"),
            ),
          ),
          Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text("Amirouche Lounaci - ÉTUDIANT", style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("Quelqu'un peut partager les notes du cours de ce matin ?"),
            ),
          ),
        ],
      ),
    );
  }
}