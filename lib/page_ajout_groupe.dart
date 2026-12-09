import 'package:flutter/material.dart';
import 'models/groupe.dart';

class AjoutGroupePage extends StatefulWidget {
  final Groupe? groupe;
  const AjoutGroupePage({super.key, this.groupe});

  @override
  State<AjoutGroupePage> createState() => _AjoutGroupePageState();
}

class _AjoutGroupePageState extends State<AjoutGroupePage> {
  final _formKey = GlobalKey<FormState>();
  final nomController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
void initState() {
  super.initState();
  if (widget.groupe != null) {
    nomController.text = widget.groupe!.nom;
    descriptionController.text = widget.groupe!.description;
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ajouter un groupe")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nomController,
                decoration: InputDecoration(labelText: "Nom du groupe"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Entrez un nom";
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: descriptionController,
                decoration: InputDecoration(labelText: "Description"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Entrez une description";
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.pop(
                      context,
                      Groupe(nom: nomController.text, description: descriptionController.text),
                    );
                  }
                },
                child: Text("Ajouter"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}