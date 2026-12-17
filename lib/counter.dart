import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget
{
  const CounterScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _CounterScreenState();
    
  }
}
class _CounterScreenState extends State<CounterScreen>
{
  void increment(){
    counter++;
  }
  int counter=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Counter Screen'),),
      body: Column(
        children: [
          Container(
            height: 200,
            width: 200,
           
            decoration: BoxDecoration(
              color: counter <=10 ? Colors.red 
                     :counter<=20?Colors.yellow:Colors.green
              ,
              shape: BoxShape.circle
            ),
            child: Center(child: Text('Counter : $counter',
            style: TextStyle(fontSize: 30),
            ),
            
            ),
          ),
          SizedBox(height: 10,),
          Row(
            children: [
              ElevatedButton(onPressed: (){
              //  counter++;
                setState(increment);

              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: Size(100, 50)
              ), child: Text('+',
            
              style: TextStyle(fontSize: 20,color: Colors.white),),
              ),
              SizedBox(width: 10,),
              ElevatedButton(onPressed: (){
               
                counter=0;
                setState((){}
                
                );

              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: Size(100, 50)
              ), child: Text('Reset',
            
              style: TextStyle(fontSize: 20,color: Colors.white),),
              )
            ],
          )

        ],
      ),
    );
   
  }

}