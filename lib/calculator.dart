import 'package:flutter/material.dart';

class calculator extends StatelessWidget {
TextEditingController val1controller=TextEditingController();
TextEditingController val2controller=TextEditingController();
TextEditingController resultcontroller=TextEditingController();

  calculator({super.key});
void add()
{
  int num1=int.parse(val1controller.text);
  int num2=int.parse(val2controller.text);
  int sum=num1+num2;
  resultcontroller.text=sum.toString();
}
void sub()
{
  int num1=int.parse(val1controller.text);
  int num2=int.parse(val2controller.text);
  int sum=num1-num2;
  resultcontroller.text=sum.toString();
}
void div()
{
  int num1=int.parse(val1controller.text);
  int num2=int.parse(val2controller.text);
  double sum=num1/num2;
  resultcontroller.text=sum.toString();
}
void mul()
{
  int num1=int.parse(val1controller.text);
  int num2=int.parse(val2controller.text);
  int sum=num1*num2;
  resultcontroller.text=sum.toString();
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(title:Text('Basic Calculator')),
      body:Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children:[
            Text('Number 1',style: TextStyle(fontSize: 18),),
            SizedBox(height: 5,),
            TextFormField(
              controller: val1controller,
              decoration: InputDecoration(
              border: OutlineInputBorder()
            ),),
            SizedBox(height: 10,),
            Text('Number 2',style: TextStyle(fontSize: 18),),
            SizedBox(height: 5,),
            TextFormField(
              controller: val2controller,
              decoration: InputDecoration(
              border: OutlineInputBorder()
            ),),
            SizedBox(height: 10,),
            Text('Result',style: TextStyle(fontSize: 18),),
            SizedBox(height: 5,),
            TextFormField(
              readOnly: true,
              controller: resultcontroller,
              decoration: InputDecoration(
              border: OutlineInputBorder()
            ),),
            SizedBox(height: 5,),
            ElevatedButton(
              style:ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                textStyle: TextStyle(fontSize: 20,
                           fontWeight: FontWeight.bold),
                shape: BeveledRectangleBorder(
                  borderRadius: BorderRadius.circular(10)
                ),
                minimumSize: Size(100, 50)
              ),
              onPressed: add, child: Text('+',style: TextStyle(fontSize: 18))),


            SizedBox(height: 5,),
            ElevatedButton(
              style:ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                textStyle: TextStyle(fontSize: 20,
                           fontWeight: FontWeight.bold),
                shape: BeveledRectangleBorder(
                  borderRadius: BorderRadius.circular(10)
                ),
                minimumSize: Size(100, 50)
              ),
              onPressed: mul, child: Text('*',style: TextStyle(fontSize: 18))),


              SizedBox(height: 5,),
            ElevatedButton(
              style:ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                textStyle: TextStyle(fontSize: 20,
                           fontWeight: FontWeight.bold),
                shape: BeveledRectangleBorder(
                  borderRadius: BorderRadius.circular(10)
                ),
                minimumSize: Size(100, 50)
              ),
              onPressed: sub, child: Text('-',style: TextStyle(fontSize: 18))),


              SizedBox(height: 5,),
            ElevatedButton(
              style:ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                textStyle: TextStyle(fontSize: 20,
                           fontWeight: FontWeight.bold),
                shape: BeveledRectangleBorder(
                  borderRadius: BorderRadius.circular(10)
                ),
                minimumSize: Size(100, 50)
              ),
              onPressed: div, child: Text('/',style: TextStyle(fontSize: 18)))
          ]
        ),
      )

    );
  }
}