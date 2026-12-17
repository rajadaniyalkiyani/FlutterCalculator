// import 'dart:ffi';
import 'package:flutter/material.dart';

// import 'package:flutter/material.dart';

class CounterScreen2 extends StatefulWidget
{
  const CounterScreen2({super.key});

  @override
  State<StatefulWidget> createState() {
    return _CounterScreenState();
    
  }
}
class _CounterScreenState extends State<CounterScreen2>
{
  void increment(){
    height1+=5;
    width1+=5;
  }
  void decrement()
  {
       height1-=5;
    width1-=5;
  }
  double height1=50;
  double width1=50;
  int counter=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Counter Screen'),),
      body: Column(
        children: [
          Container(
            height: height1,
            width: width1,
           
            decoration: BoxDecoration(
              color: counter ==1 ? Colors.red 
                     :counter==2?Colors.blue:counter==3?Colors.green:Colors.amber
              ,
              shape: BoxShape.circle
            ),
            child: Center(child: Text('height : $height1,\nwidth:$width1',
            
            style: TextStyle(fontSize: height1/8),
            ),
            
            ),
          ),
          SizedBox(height: 10,),
          Row(
            children: [
              ElevatedButton(onPressed: (){
              //  counter++;
                setState((){});
                counter=1;

              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              // minimumSize:Size(100,50)
              ), child: Text('',
            
              style: TextStyle(fontSize: 20,color: Colors.white),),
              ),



              SizedBox(width: 10,),
              ElevatedButton(onPressed: (){
               
                counter=2;
                setState((){}
                
                );

              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
               // minimumSize:Size(100,50)
              ), child: Text('',
            
              style: TextStyle(fontSize: 20,color: Colors.white),),
              ),


               SizedBox(width: 10,),
                ElevatedButton(onPressed: (){
                 
                  counter=3;
                  setState((){}
                  
                  );
                
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                //  minimumSize: Size(100, 50)
                ), child: Text('',
                            
                style: TextStyle(fontSize: 20,color: Colors.white),),
                ),
              

              ElevatedButton(onPressed: (){
               
                counter=4;
                setState((){}
                
                );

              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
               // minimumSize: Size(100, 50)
              ), child: Text('',
            
              style: TextStyle(fontSize: 20,color: Colors.white),),
              )

            ],
          ),


           Row(
            children: [
              ElevatedButton(onPressed: (){
              //  counter++;
                increment();
                setState((){});
              

              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
               // minimumSize: Size(100, 50)
              ), child: Text('+',
            
              style: TextStyle(fontSize: 20,color: Colors.white),),
              ),
              
              ElevatedButton(onPressed: (){
              //  counter++;
              decrement();
                setState((){});
                

              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
             
              //  minimumSize: Size(100, 50)
              ), child: Text('-',
            
              style: TextStyle(fontSize: 20,color: Colors.white),),
              )])


          

        ],
      ),
    );
   
  }

}