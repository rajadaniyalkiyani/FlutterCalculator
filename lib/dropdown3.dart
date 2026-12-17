import 'package:flutter/material.dart';
import 'package:fluttercalculator/dropdown1.dart';
import 'package:fluttercalculator/dropdown2.dart';


class GrocceryItemsScreen extends StatefulWidget {
  const GrocceryItemsScreen({super.key});

  @override
  State<GrocceryItemsScreen> createState() => _GrocceryItemsScreenState();
}

class _GrocceryItemsScreenState extends State<GrocceryItemsScreen> {
  String ?selectedVal='All';
  List<String> itemCat=['All','Food','Electronic','Detergents'];
  List<ItemModel> filterList=[];
  @override
  void initState(){
    filterList=itemslist;
  }
  void filterData(){
    filterList=itemslist.where((element) => element.cat==selectedVal!).toList();
    setState(() {
      
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Items '),),
      body: Column(
        children: [
          Container(
            height: 50,
          width: 150,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            border: Border.all()
          ),
          child: DropdownButton(
            isExpanded: true,
            value: selectedVal,
            items: itemCat.map((e){
              return DropdownMenuItem<String>(
                value:e, 
                child:Text(e));

            }).toList(),
            onChanged: (val){
              selectedVal=val;
              filterData();
              setState(() {
                
              });
            },
          ),
          ),
          Expanded(child: Container(
            child: ListView.builder(
              itemCount: filterList.length,
              itemBuilder: (context,index){
                return ListTile(
                  title: Text(filterList[index].name),
                  trailing: IconButton(onPressed: (){

                  },icon: Icon(Icons.delete),),
                );
              }) ,
          ))
        ],
      ),
    );
  }
}