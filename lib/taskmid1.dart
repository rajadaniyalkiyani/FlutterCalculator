import 'package:flutter/material.dart';
import 'package:fluttercalculator/calculator.dart';
class Taskmid1 extends StatefulWidget {
  const Taskmid1({super.key});
  @override
  State<Taskmid1> createState() => _taskscreen();
}
class _taskscreen extends State<Taskmid1> {
  String ?choice="1";
  int amount=0;
    var val1controller=TextEditingController();
      var val2controller=TextEditingController();


calculate()
{
  double distance=double.parse(val2controller.text);
   double weight=double.parse(val1controller.text);
   double rate=1.5;
   if(weight > 10)
      rate=3.5;
  else if(weight > 3)
      rate=2.5;

      if(choice=="2")
      rate=rate*2;

  double payable=    distance*rate;

   amount=int.parse(payable.toString());

  //  if(weight<3)
  //  {

  //  double a=distance*1.5;
  //  if(choice=="1")
  //  amount=int.parse(a.toString());

  //  else
  //  amount=int.parse((2*a).toString());
  //  }
  //  else{
  //   if(weight<10)
  //   {
  //   double a=distance*2.5;
  //  if(choice=="1")
  //  amount=int.parse(a.toString());

  //  else
  //  amount=int.parse((2*a).toString());
  //   }else{
  //      double a=distance*3.5;
  //  if(choice=="1")
  //  amount=int.parse(a.toString());

  //  else
  //  amount=int.parse((2*a).toString());
  //   }
    
  //  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Radio example'),),
      body: Column(
        children: [
          
          Text("Weight"),
          TextFormField(
                      controller: val1controller,
                      decoration: InputDecoration(
                                     border: OutlineInputBorder(),
                                     hintText: "Weight(kg)",
                                     )
                    ),



          Text("Distance"),

          TextFormField(
                      controller: val2controller,
                      decoration: InputDecoration(
                                     border: OutlineInputBorder(),
                                     hintText: "Weight(kg)",
                                     )
                    ),

          Row(
            children: [
              Radio(
                value: '1', 
                groupValue: choice, 
                onChanged: (String ? data){
                  choice=data;
                  setState(() {
                    
                  });
                }
                ),
                 Text("Standard"),
                 Radio(
            value: '2', 
            groupValue: choice, 
            onChanged: (String ? data){
              choice=data;
              setState(() {
                
              });
            
            }
            ),

            Text("Express")

            

            ],
          ),

           ElevatedButton(
          onPressed: 
               () {
                  setState(() {
                    
                    calculate();
                    }
                    
                    
                  );
                }
                
                ,
               // Disable if at first question
          child: Text("CALCULATE"),


        ),

        Text("Amount payable${amount}")

            

      ],),
    );
  }
}