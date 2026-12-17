import 'package:flutter/material.dart';
import 'package:fluttercalculator/studen.dart';

class Student2 extends StatefulWidget
{

  const Student2({super.key});

  @override
  State<StatefulWidget> createState() {
    return _Student2screen();
  }
}

class _Student2screen extends State<Student2>
{
  List<student> slist=[];
  _Student2screen(){
    double gpa=3.0;
   for(int i=0;i<11;i++)
   {

    slist.add(student(name: "Ali$i", age: i, cgpa: gpa, Arid:"$i"));
    gpa+=0.1;
   }
  }
   @override
  Widget build(BuildContext context)
 {
    return Scaffold(
body: 
      ListView.builder(
        itemCount: slist.length,
        itemBuilder:(context,I){
          return Column(
            children: [
              Text(slist[I].name,
               style: TextStyle(
              
             color : slist[I].cgpa<3.1?Colors.red:slist[I].cgpa>3.5?Colors.green:Colors.yellow),
             ), Text(slist[I].cgpa.toString())
              
            ],
          );

        }
      )

    );
}
}