import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  return runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text("Roll A Die",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight(600),
              fontSize: 30.0
            )
          ),
          backgroundColor: Colors.red,
        ),
        body: DicePage(),
      ),
    )
  );
}

class DicePage extends StatefulWidget {
  const DicePage({super.key});

  @override
  State<DicePage> createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {
  int leftDie = 2;
  int rightDie = 3;

  void randomNumber(){
    setState(() {
      leftDie = Random().nextInt(6) + 1;
      rightDie = Random().nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            leftDie == 6 && rightDie == 6
              ? "DOUBLE SIX! 🎉"
              : leftDie == rightDie
                ? "Matched 👍"
                : "Roll to match!",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: leftDie == 6 && rightDie == 6
                ? Colors.green
                : leftDie == rightDie
                  ? Colors.blue
                  : Colors.black54
            ),
          ),
          SizedBox(height: 70),
          Row(
           children: [
            Expanded(
              child: TextButton(
                onPressed: (){
                  setState(() {
                    randomNumber();
                  });
                },
                child: Image(image: AssetImage("images/dice$leftDie.png")),
              ),
            ),
            Expanded(
              child: TextButton(
                onPressed: (){
                  setState(() {
                    randomNumber();
                  });
                },
                child: Image(image: AssetImage("images/dice$rightDie.png")),
              ),
            ),
          ],
          ),
        ],

      ),
    );
  }
}


