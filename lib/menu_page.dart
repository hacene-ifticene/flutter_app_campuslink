import 'package:flutter/material.dart';
import 'accueil_page.dart';
import 'recherche_page.dart';
import 'page_liste_groupes.dart';
import 'evenement_page.dart';
import 'discussions_page.dart';
import 'profil_page.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  int indexPage = 0;

  final List<Widget> pages = [
    AccueilPage(),
    RecherchePage(),
    ListGroupes(),
    EvenementPage(),
    DiscussionsPage(),
    ProfilPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[indexPage],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: indexPage,
        onTap: (index) {
          setState(() {
            indexPage = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Accueil"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Recherche"),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: "Groupes"),
          BottomNavigationBarItem(icon: Icon(Icons.event), label: "Événements"),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Discussions"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }
}