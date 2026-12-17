import 'package:flutter/material.dart';
import 'package:fluttercalculator/Question2.dart';
import 'package:fluttercalculator/QuestionP.dart';

class Mcqscreen extends StatefulWidget {
  const Mcqscreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _McqScreenState();
  }
}

class _McqScreenState extends State<Mcqscreen> {
  int index = 0, c = 0, n = 0, w = 0,counter=0;
  List<Previous> Answer = [];
  String? Ans;
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: index < qlist.length ? play() : result(),
    );
  }

  Widget play() { 
    if(counter==0)
    {
      counter++;
      for(int i=0;i<qlist.length;i++){
           Answer.add(Previous(co: c, nu: n, wo: w,ans: null));
      }
    }
    

    return Column(
      children: [
        Text("${index + 1}. ${qlist[index].text}"),
        Row(children: [
          Radio<String>(
            value: qlist[index].opt1,
            groupValue: Ans,
            onChanged: (String? val) {
              setState(() {
                Ans = val;
                Answer[index].ans = val;
              });
            },
          ),
          Text(qlist[index].opt1),
        ]),
        Row(children: [
          Radio<String>(
            value: qlist[index].opt2,
            groupValue: Ans,
            onChanged: (String? val) {
              setState(() {
                Ans = val;
                Answer[index].ans = val;
              });
            },
          ),
          Text(qlist[index].opt2),
        ]),
        Row(children: [
          Radio<String>(
            value: qlist[index].opt3,
            groupValue: Ans,
            onChanged: (String? val) {
              setState(() {
                Ans = val;
                Answer[index].ans = val;
              });
            },
          ),
          Text(qlist[index].opt3),
        ]),
        ElevatedButton(
          onPressed: () {
            setState(() {
               // Ans=Answer[index].ans;
              if (Ans == null) {
                n++;
              } else if (Ans == qlist[index].correct) {
                c++;
              } else {
                w++;
              }
              // Store the result before moving to the next question
              Answer[index].ans=Ans;
              Answer[index].nu= n;

              Answer[index].wo= w;

              Answer[index].co= c;

              
              index++;
              setState(() {
                
              });
                
                Ans=Answer[index].ans;
          
            

            });
          },
          child: Text("Next   Correct: $c  Wrong: $w  Skipped: $n"),
        ),
        ElevatedButton(
          onPressed: index > 0
              ? () {
                  setState(() {
                    index--;
                    if(index>1){
                    Ans = Answer[index].ans;
                    c = Answer[index-1].co;
                    w = Answer[index-1].wo;
                    n = Answer[index-1].nu;
                    }
                    else{
                      Ans = Answer[index].ans;
                      c=0;w=0;n=0;
                    }
                  });
                }
              : null, // Disable if at first question
          child: Text("Previous"),
        ),
      ],
    );
  }

  Widget result() {
    return Center(
      child: Text("Correct: $c  Wrong: $w  Skipped: $n"),
    );
  }
}
