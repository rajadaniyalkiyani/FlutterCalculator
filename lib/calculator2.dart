import 'package:flutter/material.dart';

class Calculator2 extends StatelessWidget {
  TextEditingController val1controller = TextEditingController();
  TextEditingController val2controller = TextEditingController();
  TextEditingController resultcontroller = TextEditingController();

  Calculator2({super.key});
  bool isFirstControllerActive = true;

  void handleInput(String input) {
    if(input=="+" || input=="-" ||input=="*" ||input=="/")
    {
    int result=0;
     int num1=int.parse(val1controller.text) ;
     int num2=int.parse(val2controller.text) ;
      switch (input) {
        case "+":
          result = num1 + num2;
          break;
        case "-":
          result = num1 - num2;
          break;
        case "*":
          result = num1 * num2;
          break;
        case "/":
          double a = num1/num2;
          result = a.toInt();
          break;
        
    }
    resultcontroller.text=result.toString();
    val1controller.text=0.toString();
    val2controller.text=0.toString();
    }else
    {
    if (input == "=") {
      isFirstControllerActive = false; // Switch to the second controller
    } else {
      if (isFirstControllerActive) {
        val1controller.text += input;
      } else {
        val2controller.text += input;
      }
    }
  }
  }

  void add() {
    int num1 = int.parse(val1controller.text);
    int num2 = int.parse(val2controller.text);
    int sum = num1 + num2;
    resultcontroller.text = sum.toString();
  }

  void sub() {
    int num1 = int.parse(val1controller.text);
    int num2 = int.parse(val2controller.text);
    int sum = num1 - num2;
    resultcontroller.text = sum.toString();
  }

  void div() {
    int num1 = int.parse(val1controller.text);
    int num2 = int.parse(val2controller.text);
    double sum = num1 / num2;
    resultcontroller.text = sum.toString();
  }

  void mul() {
    int num1 = int.parse(val1controller.text);
    int num2 = int.parse(val2controller.text);
    int sum = num1 * num2;
    resultcontroller.text = sum.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Full Calculator'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text("Number 1", style: TextStyle(fontSize: 18)),
                SizedBox(width: 10),
                Expanded(
                  child: TextFormField(
                    controller: val1controller,
                    decoration: InputDecoration(border: OutlineInputBorder()),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Text("Number 2", style: TextStyle(fontSize: 18)),
                SizedBox(width: 10),
                Expanded(
                  child: TextFormField(
                    controller: val2controller,
                    decoration: InputDecoration(border: OutlineInputBorder()),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text("Result", style: TextStyle(fontSize: 18)),
                SizedBox(width: 10),
                   buildTextForm("ali"),
                      
                
                Expanded(
                  child: TextFormField(
                    controller: resultcontroller,
                    decoration: InputDecoration(border: OutlineInputBorder()),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
              
            ),
            SizedBox(height: 10),

            // Button rows
            buildButtonRow(["7", "8", "9", "*"]),
            buildButtonRow(["4", "5", "6", "-"]),
            buildButtonRow(["1", "2", "3", "+"]),
            buildButtonRow(["0", "C", ".", "/"]),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    minimumSize: Size(80, 40),
                  ),
                  onPressed: () => handleInput('='),
                  child: Text('=', style: TextStyle(fontSize: 18)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildButtonRow(List<String> buttons) {
    return Row(
      children: buttons.map((text) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber,
              textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(10)),
              minimumSize: Size(80, 40),
            ),
            onPressed: () => handleInput(text),
            child: Text(text, style: TextStyle(fontSize: 18)),
          ),
        );
      }).toList(),
    );
  }
Widget buildTextForm(String labelText)
{
  
  Widget textWidget = Text(labelText);

  return TextFormField(
                    controller: resultcontroller,
                    decoration: InputDecoration(border: OutlineInputBorder(),
                    label: textWidget),
                    keyboardType: TextInputType.number,
                    
                  );

}
}
