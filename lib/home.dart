
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  //Property
  late List<String> guguName;
  late int guguNum;
  late int selectedItem;

  @override
  void initState() {
    super.initState();
    guguNum = 1;
    guguName = [
      '1',
      '2',
      '3',
      '4',
      '5',
      '6',
      '7',
      '8',
      '9',
    ];
    selectedItem = 0;

  }

  @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: Text('Picker View'),
    ),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Picker View로 이미지 선택',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold
            ),
          ),
          SizedBox(
            width: 300,
            height: 250,
            child: CupertinoPicker(
              itemExtent: 50,
              scrollController: FixedExtentScrollController(initialItem: 0),
              onSelectedItemChanged: (value) {
                selectedItem = value;
                setState(() {});
              }, 
              children: List.generate(
                9,
                (index) => Center(
                  child: SizedBox(
                    width: 50,
                    child: Text(
                      ' ${guguName[index]} 단'
                    )
                  ),
                ),)
              ) ,
          ),
          Text(
            'Selected Item : ${guguName[selectedItem]}'
          ),
          Container(
            width: 150,
            height: 400,
            child: Column(
              children: List.generate(
                9, 
                (index){
                  int multiplier = index + 1;
                  int selectedDan = int.parse(guguName[selectedItem]);
                  int result = selectedDan * multiplier;

                  return Center(
                    child: Text(
                      '$selectedDan X $multiplier = $result'
                    ) 
                  ); 
                } 
              ),
            )
          ) 
        ], 
      ), 
    ), 
  ); 
 }
}