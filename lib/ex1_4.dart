import 'package:flutter/material.dart';

class Ex1_4 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Exercice 1.4 - Décoration TextField"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Étape 1 : décoration simple
            Text("1. Décoration simple"),

            TextField(
              decoration: InputDecoration(
                labelText: "Nom",
              ),
            ),

            SizedBox(height: 20),

            // Étape 2 : avec bordure
            Text("2. Avec bordure"),

            TextField(
              decoration: InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            // Étape 3 : décoration complète
            Text("3. Décoration complète"),

            TextField(
              decoration: InputDecoration(
                labelText: "Mot de passe",
                hintText: "Entrer votre mot de passe",
                prefixIcon: Icon(Icons.lock),
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
          ],
        ),
      ),
    );
  }
}