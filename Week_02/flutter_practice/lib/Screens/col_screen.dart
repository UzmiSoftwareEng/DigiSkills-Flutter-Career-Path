import 'package:flutter/material.dart';

class ColScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.red,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        //crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            children: [
              Text(
                "Uzma Mumtaz ",
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
              Text(
                "Basit ",
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
              Text(
                "Sana ",
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                  "1  ",
                  style: TextStyle(fontSize: 20, color: Colors.white)),
              Text(
                  "2  ",
                  style: TextStyle(fontSize: 20, color: Colors.white)),
              Text(
                  "3  ",
                  style: TextStyle(fontSize: 20, color: Colors.white)),
            ],
          ),
          Row(
            children: [
              Text(
                  "4st sem  ",
                  style: TextStyle(fontSize: 20, color: Colors.white,)),
              Text(
                  "2nd sem  ",
                  style: TextStyle(fontSize: 20, color: Colors.white,)),
              Text(
                  "Graduated  ",
                  style: TextStyle(fontSize: 20, color: Colors.white,)),
            ]
          )
        ],
      ),
    );
  }
}
