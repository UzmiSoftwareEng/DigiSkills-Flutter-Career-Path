import 'dart:math';

import 'package:flutter/material.dart';

class Randomizer extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return RandomizerState();
  }
}

class RandomizerState extends State {
  int data = 0;
  bool show = false;
  bool error = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.amber),
      body: Container(
        alignment: Alignment.center,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "$data",
              style: TextStyle(
                fontSize: 24,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 15 ,),
            ElevatedButton(
              onPressed: () => changeData(0),
              child: Text('Add data'),),
            SizedBox(height: 15 ,),
            ElevatedButton(
              onPressed: () => changeData(1),
              child: Text('Subtract data'),),
              if(show ) Text(
                "Success valid data",
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            if(error) Text(
              "Error invalid range",
              style: TextStyle(
                fontSize: 24,
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 15 ,),
            ElevatedButton(
              onPressed: () => resetDate(),
              child: Text('Reset data'),),
            ],
         ),
      ),
    );
  }

  void resetDate(){
    setState(() {
      data = 0;
      show = false;
      error = false;
    });
  }
  // number 500+ => success
  // number 1000+ => error
  void changeData(int status) {
    int r = Random().nextInt(100); //generate a number 0 ---- 99
    setState(() {
      if (status == 0) {
        data = data + r;
      }else {
        data = data - r;
      }

      if(data > 500 ){
        show = true;
        error = false;
      }
      if(data > 1000){
        show = false;
        error = true;
      }
      print('Data');
    });
  }
}
