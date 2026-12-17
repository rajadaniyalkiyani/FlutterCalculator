
import 'package:flutter/material.dart';
import 'package:fluttercalculator/grocery2.dart';

class Grocery extends StatefulWidget {
  const Grocery({super.key});

  @override
  State<StatefulWidget> createState() {
    return _Groceryscreen();
  }
}

class _Groceryscreen extends State<Grocery> {
  List<Grocery2> items = [];

  String Ans = "det";
  int total=0;
  bool bil=true;

  _Groceryscreen() {
    items.add(Grocery2(name: "Bonus", price: 100, cat: "det", count: 1,check: false));
    items.add(Grocery2(name: "Ariel", price: 200, cat: "det", count: 1,check: false));
    items.add(Grocery2(name: "SURf", price: 300, cat: "det", count: 1,check: false));
    items.add(Grocery2(name: "cream", price: 100, cat: "cos", count: 1,check: false));
    items.add(Grocery2(name: "POWDER", price: 200, cat: "cos", count: 1,check: false));
    items.add(Grocery2(name: "Brush", price: 300, cat: "cos", count: 1,check: false));
    items.add(Grocery2(name: "juice", price: 100, cat: "food", count: 1,check: false));
    items.add(Grocery2(name: "apple", price: 200, cat: "food", count: 1,check: false));
    items.add(Grocery2(name: "icecream", price: 300, cat: "food", count: 1,check: false));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: bil?Display():BILL(),
    );
  }

  Widget Display() {
    return Column(
      children: [
        Row(
          children: [
            Radio<String>(
              value: "det",
              groupValue: Ans,
              onChanged: (String? val) {
                setState(() {
                  Ans = val!;
                });
              },
            ),
            Text("Detergent"),
            Radio<String>(
              value: "food",
              groupValue: Ans,
              onChanged: (String? val) {
                setState(() {
                  Ans = val!;
                });
              },
            ),
            Text("Food"),
            Radio<String>(
              value: "cos",
              groupValue: Ans,
              onChanged: (String? val) {
                setState(() {
                  Ans = val!;
                });
              },
            ),
            Text("Cosmetics"),
          ],
        ),
        Expanded(
          child: ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, I) {
              if (items[I].cat == Ans) {
                return
                    Row(
                      children: [
                         Text('${items[I].name} ${items[I].price}   '),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {});
                            items[I].count++;
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                          ),
                          child: Text(
                            '+',
                            style: TextStyle(fontSize: 20, color: Colors.white),
                          ),
                        ),
                        Text("   ${items[I].count}  "),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {});
                            if (items[I].count > 1) items[I].count--;
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                          ),
                          child: Text(
                            ' - ',
                            style: TextStyle(fontSize: 20, color: Colors.white),
                          ),
                        ),
                         Checkbox(
                         value:items[I].check,
                         onChanged:(bool ? val)
                         {
                
                        setState(() {
                         val=!items[I].check;
                         items[I].check=val!;
                                      });

                        }  ),
                      ],

                   
                    );
                  
                
              } else {
                return Container();
              }
            },
          ),
        ),
         ElevatedButton(onPressed: (){
                  total = 0;
                  for (var item in items) {
                    if (item.check) {
                      total += item.count * item.price;
                    }
                  }

                   setState(() =>  bil=false);
                    },
                    

                  child: Text(" BILL "))
      ],
    );
  }
Widget BILL() {
  return Column(
    children: [
      Text("Your Bill"),
      Expanded(
        child: ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, I) {
            if (items[I].check) {
              return Row(
                children: [
                  Text(items[I].name),
                  Text(" ${items[I].count} "),
                  Text(" ${items[I].count * items[I].price} "),
                  ElevatedButton(
                 onPressed: () {
                  setState((){
                    items[I].check=false;
                    total = 0;
                    for (var item in items) {
                    if (item.check) {
                      total += item.count * item.price;
                    }
                    BILL();
                  }});
                },
                child: Text("delete"),
              ),


                ],
              );
            } else {
              return Container();
            }
          },
        ),
      ),
      Text("Total Bill: RS$total"),
      ElevatedButton(
        onPressed: () {
          setState(() {
            bil = true;
          });
        },
        child: Text("Back"),
      ),
    ],
  );
}

}