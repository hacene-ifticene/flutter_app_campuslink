import 'package:flutter/material.dart';

class DiscussionsPage extends StatelessWidget {
  const DiscussionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Discussions"),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          TextField(
            decoration: InputDecoration(hintText: "Rechercher"),
          ),
          SizedBox(height: 16),
          Card(
            child: ListTile(
              title: Text("Younes Boukouchi - PROF", style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("N'oubliez pas le Test …"),
              trailing: Text("1"),
            ),
          ),
          Card(
            child: ListTile(
              title: Text("Amirouche Lounaci", style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("On se retrouve à la bibliothèque"),
              trailing: Text("1"),
            ),
          ),
          Card(
            child: ListTile(
              title: Text("F O", style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("Tu as les notes du cours ?"),
              trailing: Text("Hier"),
            ),
          ),
          Card(
            child: ListTile(
              title: Text("MS", style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("TSIQ Section 4"),
              trailing: Text("Hier"),
            ),
          ),
        ],
      ),
    );
  }
}