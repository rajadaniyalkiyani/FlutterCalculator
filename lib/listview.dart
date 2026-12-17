import 'package:flutter/material.dart';
class Listview extends StatefulWidget {
  const Listview({super.key});

  @override
  State<StatefulWidget> createState() {
    return _Listviewscreen();
  }
}
class _Listviewscreen extends State<Listview>
{
@override
  Widget build(BuildContext context)
 {
    return Scaffold(

      body: 
      ListView.builder(
        itemCount: 3,
        itemBuilder: (context,I)
        {
          return Container(
            color: I==1?Colors.blue:I==2?Colors.amber:Colors.blueGrey,
            child: Text("$I"),
          );
        }
        
        )
    );
    
  }
}
