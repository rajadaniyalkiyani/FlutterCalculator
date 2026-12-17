import 'package:flutter/material.dart';

class Calculator2 extends StatefulWidget {
  const Calculator2({super.key});

  @override
  _Calculator2State createState() => _Calculator2State();
}

class _Calculator2State extends State<Calculator2> {
  TextEditingController val1controller = TextEditingController();
  TextEditingController val2controller = TextEditingController();
  TextEditingController resultcontroller = TextEditingController();
  bool isFirstControllerActive = true;

  void handleInput(String input) {
    if (input == "=") {
      setState(() {
        isFirstControllerActive = false; // Switch to second controller
      });
    } else if (input == "C") {
      setState(() {
        val1controller.clear();
        val2controller.clear();
        resultcontroller.clear();
        isFirstControllerActive = true;
      });
    } else {
      setState(() {
        if (isFirstControllerActive) {
          val1controller.text += input;
        } else {
          val2controller.text += input;
        }
      });
    }
  }

  void add() {
    int num1 = int.tryParse(val1controller.text) ?? 0;
    int num2 = int.tryParse(val2controller.text) ?? 0;
    resultcontroller.text = (num1 + num2).toString();
  }

  void sub() {
    int num1 = int.tryParse(val1controller.text) ?? 0;
    int num2 = int.tryParse(val2controller.text) ?? 0;
    resultcontroller.text = (num1 - num2).toString();
  }

  void div() {
    int num1 = int.tryParse(val1controller.text) ?? 0;
    int num2 = int.tryParse(val2controller.text) ?? 1; // Avoid division by zero
    resultcontroller.text = (num1 / num2).toString();
  }

  void mul() {
    int num1 = int.tryParse(val1controller.text) ?? 0;
    int num2 = int.tryParse(val2controller.text) ?? 0;
    resultcontroller.text = (num1 * num2).toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Full Calculator'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(controller: val1controller, decoration: InputDecoration(labelText: "Number 1")),
            TextField(controller: val2controller, decoration: InputDecoration(labelText: "Number 2")),
            TextField(controller: resultcontroller, decoration: InputDecoration(labelText: "Result")),

            SizedBox(height: 20),

            // Number Buttons Row
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(9, (index) {
                return ElevatedButton(
                  onPressed: () => handleInput((index + 1).toString()), // Anonymous function for numbers 1-9
                  child: Text((index + 1).toString()),
                );
              }),
            ),

            SizedBox(height: 10),

            // Clear, Equals, and Operators Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: () => handleInput("C"), child: Text("C")),
                ElevatedButton(onPressed: () => handleInput("="), child: Text("=")),
                ElevatedButton(onPressed: add, child: Text("+")),
                ElevatedButton(onPressed: sub, child: Text("-")),
                ElevatedButton(onPressed: mul, child: Text("*")),
                ElevatedButton(onPressed: div, child: Text("/")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
