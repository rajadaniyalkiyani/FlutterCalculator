import 'package:flutter/material.dart';

class checkboxscreen extends StatefulWidget
{
  const checkboxscreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _checkboxscreen1();
    
  }
}
class _checkboxscreen1 extends State<checkboxscreen>
{
  
  bool ishoc=false,iscrc=false,isfoot=false;
  String Selection="Selected games\n";
void checkSelection()
{
  Selection="Selected games\n";

  if(ishoc)
  {
    Selection="$Selection HOCKEY\n";
  }
   if(iscrc)
  {
    Selection="$Selection Cricket\n";
  }
   if(isfoot)
  {
    Selection="$Selection FOOTBALL\n";
  }
  setState(() {
    
  });
  
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('FAV GAMES'),),
      body: Column(
        children: [
           Row(
            children: [
             Checkbox(
                value:ishoc,
                onChanged:(bool ? val)
                {
                  ishoc=val!;
                  checkSelection();
                  

                }
              

              ),
              Text("Hockey")

            ],
           ),
           Row(
            children: [
             Checkbox(
                value:iscrc,
                onChanged:(bool ? val)
                {
                  iscrc=val!;
                  checkSelection();

                }
              

              ),
              Text("Cricket")

            ],
           ),
           Row(
            children: [
             Checkbox(
                value:isfoot,
                onChanged:(bool ? val)
                {
                  isfoot=val!;
                  checkSelection();

                }
              

              ),
              Text("Football")

            ],
           ),
           Text(Selection)

        ],
      ),
    );
   
  }

}