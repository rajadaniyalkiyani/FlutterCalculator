import 'package:flutter/material.dart';

class Assignment1 extends StatefulWidget
{
  const Assignment1({super.key});

  @override
  State<StatefulWidget> createState() {
    return _Assignment11();
    
  }
}
class _Assignment11 extends State<Assignment1>
{  
  var val1controller=TextEditingController();
  var val2controller=TextEditingController();
  var textController=TextEditingController();
  double bmi=0;
  handleInput()
  {
   double height=double.parse(val2controller.text);
   double weight=double.parse(val1controller.text);
   height=height/100;
   height=height*height;

   bmi=weight/height;
   textController.text=bmi.toString();
  bmi<=18.5?counter=1:bmi<=24.5?counter=2:bmi<=29.9?counter=3:counter=4;
  setState(() {
    
  });
  }
  int counter=0;
@override
  Widget build(BuildContext context) {

    return Scaffold(
  
     appBar: AppBar(title: Text('BMI CALCULATOR'),
             shadowColor: Colors.blue,
             backgroundColor: Colors.blueAccent,),
     body: Column(
              children: [
               
                  SizedBox(height: 50,width: 800,
                    child: TextFormField(
                      controller: val1controller,
                      decoration: InputDecoration(
                                     border: OutlineInputBorder(),
                                     hintText: "Weight(kg)",
                                     )
                    ),
                  ),
                   SizedBox(height: 50,width: 800,
                    child: TextFormField(
                      controller: val2controller,
                      decoration: InputDecoration(
                                     border: OutlineInputBorder(),
                                     hintText: "Height(cm)",
                                     )
                    ),
                  ),

                 ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    minimumSize: Size(200, 40),
                  ),
                  onPressed: () => handleInput(),
                  child: Text('Calculate BMI', style: TextStyle(fontSize: 18)),
                ),
              TextField(
              controller: textController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter text here",
              ),
            ),
               Container(
            height: 50,
            width: 600,
            
           
            decoration: BoxDecoration(
              color: counter ==1 ? Colors.yellow:Colors.grey,
              shape: BoxShape.rectangle
            ),
             child: Center(child: Text('under weight(<18.5)'))
            
          ), 

    
           Container(
            height: 50,
            width: 600,
            
           
            decoration: BoxDecoration(
              color: counter ==2 ?Colors.green: Colors.grey,
              shape: BoxShape.rectangle
            ),
             child: Center(child: Text('under weight(18.5-24.9)'))
            
          ),




           Container(
            height: 50,
            width: 600,
            
           
            decoration: BoxDecoration(
              color: counter ==3 ? Colors.red:Colors.grey,
              shape: BoxShape.rectangle
            ),
             child: Center(child: Text('under weight(25-29.9)'))
            
          ),


           Container(
            height: 50,
            width: 600,
            
           
            decoration: BoxDecoration(
              color: counter ==4 ?Colors.orange: Colors.grey,
              shape: BoxShape.rectangle
            ),
             child: Center(child: Text('under weight(30)'))
            
          ),
          
              ],
      


     ),


    );
    
    }
}