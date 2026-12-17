import 'dart:math';

import 'package:flutter/material.dart';

class onepagemulview extends StatefulWidget
{
  const onepagemulview({super.key});

  @override
  State<StatefulWidget> createState() {
    return _CounterScreenState();
    
  }
}
class _CounterScreenState extends State<onepagemulview>
{

 
  int counter=1;
  int Score=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Counter Screen'),),
      body:counter==1?playgame():counter==2?game():end()
        
          
          
             

    );
    }

Widget playgame()
{
  return 
     ElevatedButton(onPressed: (){
              //  counter++;
                onPressed:setState((){
                  
                 counter=2;
                   


                  });

              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: Size(100, 50)
              ), child: Text('PLAY',
            
              style: TextStyle(fontSize: 20,color: Colors.white),),
              );
  
}
  int life=3;
Widget game() {
  Random a = Random();
  int c = a.nextInt(100);
  int b = a.nextInt(100);
  int sum1 = c + b;
  TextEditingController val1controller = TextEditingController();

  return Column(
    children: [
      Text('Sum of $c AND $b', style: TextStyle(fontSize: 18)),
      TextFormField(
        controller: val1controller,
        decoration: InputDecoration(border: OutlineInputBorder()),
        keyboardType: TextInputType.number,
      ),
      Text('Life remaining = $life', style: TextStyle(fontSize: 18)),
      SizedBox(height: 10),
      ElevatedButton(
        onPressed: () {
          setState(() {
            life--;
            if (life > 0) {
              int userAnswer = int.tryParse(val1controller.text.trim()) ?? -1;
              if (userAnswer == sum1) {
                counter = 3;
                Score=life+1;
              } else {
                counter = 2;
              }
            } else {
              counter = 3; // Move to end screen when lives run out
            }
          });
        },
        style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
        child: Text('Submit', style: TextStyle(fontSize: 20, color: Colors.white)),
      ),
    ],
  );
}


Widget end(){
  return Column(
    children:[
      Text(' Score = $Score',style: TextStyle(fontSize: 18),),

    ]
  );
}

}         

        
   
