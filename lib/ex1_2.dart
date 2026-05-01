import 'package:flutter/material.dart';

class Ex1_2 extends StatelessWidget{
    @override
    Widget build(BuildContext context){
        return Scaffold(
            body: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                    mainAxisAlignement: MainAxisAlignement.center,
                    children:[

                        //Méthode CounterText statique
                        Text("Méthode 1: statique"),
                        
                        TextField(
                            decoration: InputDecoration(
                                labelText: "Nom",
                                counterText: "0 caractères",
                                border: OutlineInputBorder(),
                            ),
                        ),

                        SizedBox(height: 40),
                        
                        //Méthode compeur dynamique
                        Text("Méthode 2: dynamique"),

                        CounterTextField(),
                    ],
                ),
            ),
        );
    }
}

//Widget pour méthode 2
class CounterTextField extends StatefulWidget {
  @override
  State<CounterTextField> createState() => _CounterTextFieldState();
}

class _CounterTextFieldState extends State<CounterTextField> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: (text) {
        setState(() {
          count = text.length;
        });
      },
      decoration: InputDecoration(
        labelText: "Nom",
        counterText: "$count caractères",
        border: OutlineInputBorder(),
      ),
    );
  }
}