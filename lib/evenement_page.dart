import 'package:flutter/material.dart';

class EvenementPage extends StatelessWidget {
  const EvenementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Événement Boréal"),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text("À venir   Cette semaine   Mes activités", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          SizedBox(height: 16),
          Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text("10 OCT - Atelier CV", style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("Atelier Boréal • Ouvert à tous les étudiants"),
              trailing: ElevatedButton(
                onPressed: () {
                  print("Tu as cliqué sur Participer.");
                },
                child: Text("Participer"),
              ),
            ),
          ),
          Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text("15 OCT - Tournoi de soccer", style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("Gymnase • Ouvert à tous les étudiants"),
              trailing: ElevatedButton(
                onPressed: () {
                  print("Tu as cliqué sur Participer.");
                },
                child: Text("Participer"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}