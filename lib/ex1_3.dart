import 'package:flutter/material.dart';

class Ex1_3 extends StatefulWidget {
  @override
  State<Ex1_3> createState() => _Ex1_3State();
}

class _Ex1_3State extends State<Ex1_3> {
  // Controllers
  TextEditingController num1Controller = TextEditingController();
  TextEditingController num2Controller = TextEditingController();

  int result = 0;

  String errorMessage = "";

  void addition() {
    setState(() {
      //Conversion
      int? a = int.tryParse(num1Controller.text);
      int? b = int.tryParse(num2Controller.text);

      if (a == null || b == null) {
        errorMessage = "Veuillez entrer des nombres valides !";
        result = 0;
      } else {
        errorMessage = "";
        result = a + b;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Exercice 1.3 - Version sécurisée"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Champ 1
            TextField(
              controller: num1Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Nombre 1",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            // Champ 2
            TextField(
              controller: num2Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Nombre 2",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            // Bouton
            ElevatedButton(
              onPressed: addition,
              child: Text("Additionner"),
            ),

            SizedBox(height: 20),

            // Résultat
            Text(
              "Résultat : $result",
              style: TextStyle(fontSize: 20),
            ),

            SizedBox(height: 10),

            // Message d'erreur
            if (errorMessage.isNotEmpty)
              Text(
                errorMessage,
                style: TextStyle(color: Colors.red),
              ),
          ],
        ),
      ),
    );
  }
}