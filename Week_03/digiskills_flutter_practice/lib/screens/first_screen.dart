import 'package:digiskills_flutter_practice/screens/second_screen.dart';
import 'package:digiskills_flutter_practice/student.dart';
import 'package:flutter/material.dart';

class FirstScreen extends StatefulWidget {
  @override
  State<FirstScreen> createState() => FirstScreenState();
}

class FirstScreenState extends State<FirstScreen> {
  String userName = 'Basit Ali is my best brother';
  Student s1 = new Student('uzma mumtaz', 'Islamabad', 'assets/images/pizza.jpg');
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Center(
          child: InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SecondScreen(userName, s1)),
            ),
            child: Text(
              "This is my 1st screen",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 30,
                color: Colors.black26,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
