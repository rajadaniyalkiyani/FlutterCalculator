import 'package:flutter/material.dart';
//important
class Assignment2 extends StatefulWidget
{
  const Assignment2({super.key});

  @override
  State<StatefulWidget> createState() {
    return _Assignment22();
    
  }
}
class _Assignment22 extends State<Assignment2>
{  


  var val1controller=TextEditingController();
  var val2controller=TextEditingController(text:"Total challan:" );
  var val3controller=TextEditingController(text: "Total collection");
 int amount=0;
 bool signal=false;
 bool helmet=false;
 bool speed=false;
 int total_challan=0;



  handleInput()
  {
     int temp=0;
    


    if(speed==true){
      temp+=600;

    }
    if(helmet==true){
      temp+=500;

    }
  
  if(signal==true){
      temp+=400;

    }
   amount+=temp;
    val2controller.text="Total challan:$total_challan";
    val3controller.text="Total collection$amount";
      signal=false;
      helmet=false;
      speed=false;





  setState(() {
    
  });
  }
  int counter=0;
@override
  Widget build(BuildContext context) {

    return Scaffold(
  
     appBar: AppBar(title: Text('CHALLAN MANAGEMENT'),
             shadowColor: Colors.blue,
             backgroundColor: Colors.blueAccent,),
     body: Column(
              children: [
               
                  SizedBox(height: 50,width: 800,
                    child: TextFormField(
                      controller: val1controller,
                      decoration: InputDecoration(
                                     border: OutlineInputBorder(),
                                     hintText: "Enter vehicle number",
                                     )
                    ),
                  ),

                    Row(
            children: [
             Checkbox(
                value:signal,
                onChanged:(bool ? val)
                {
                  signal=val!;
                setState(() {
                  
                });

                }
              

              ),
              Text("Signal(Fine Rs:400)")

            ],
           ),
             Row(
            children: [
             Checkbox(
                value:helmet,
                onChanged:(bool ? val)
                {
                  helmet=val!;
                 setState(() {
                   
                 });

                }
              

              ),
              Text("helmet(Fine Rs:500)")

            ],
           ),
             Row(
            children: [
             Checkbox(
                value:speed,
                onChanged:(bool ? val)
                {
                  speed=val!;
                 setState(() {
                   
                 });

                }
              

              ),
              Text("Speed (Fine Rs:600)")

            ],
           ),

                   
                 ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    minimumSize: Size(200, 40),
                  ),
                  onPressed: (){ 
                          
                          total_challan++;
                      
                          handleInput();
                       
                  },
                  child: Text('Add Challan', style: TextStyle(fontSize: 18)),
                ),
              SizedBox(
                height: 40,
                width: 800,
                child: TextField(
                controller: val2controller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "",
                  
                ),
                
                            ),
              ),
              

              SizedBox(
                height: 40,
                width: 800,
                child: TextField(
                controller: val3controller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "",
                  
                ),
                
                            ),
              ),
                

    
              ],
      


     ),


    );
    
    }
}