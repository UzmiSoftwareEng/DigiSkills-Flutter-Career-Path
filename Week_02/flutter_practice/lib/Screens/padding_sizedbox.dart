import 'package:flutter/material.dart';

class PaddingSizedbox extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue,
      child: Padding(padding: EdgeInsets.symmetric(vertical: 30, ),
      child:  Column(
        children: [
          Text(
              "1  ",
              style: TextStyle(fontSize: 20, color: Colors.white),
          ),
           SizedBox(height: 30),
          Text(
              "2  ",
              style: TextStyle(fontSize: 20, color: Colors.white),
          ),
          Spacer(),
          Text(
              "3  ",
              style: TextStyle(fontSize: 20, color: Colors.white)),
        ],
      ),
      ), );
  }

}