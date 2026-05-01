import 'package:flutter/material.dart';

class Ex1_1 extends StatelessWidget{
    @override
    Widget build(BuildContext context){
        return Scaffold(
            body: Column(
                mainAxisAlignement: MainAxisAlignement.center,
                children: [
                    Text("Méthode 1: Center"),
                    Method1(),

                    SizeBox(height: 30),

                    Text("Méthode 2: Container"),
                    Method2(),
                ],
            ),
        );
    }
}


// Method1: Center Widget (simple et rapide pour centrer)
class Method1 extends StatelessWidget{
    @override
    Widget build(BuildContext context){
        return Center(
            child: TextField(
                decoration: InputDecoration(
                    labelText: "Center method",
                ),
            ),
        );
    }
}

// Method2: Container avec alignement (plus flexible)
class Method2 extends StatelessWidget{
    @override
    Widget build(BuildContext context){
        return Container(
            alignement: Alignement.center,
            child: TextField(
                decoration: InputDecoration(
                    labelText: "Container method",
                ),
            ),
        );
    }
}