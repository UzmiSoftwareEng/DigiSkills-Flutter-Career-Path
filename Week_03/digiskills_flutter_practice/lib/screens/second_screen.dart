import 'package:digiskills_flutter_practice/screens/second_screen.dart';
import 'package:digiskills_flutter_practice/student.dart';
import 'package:flutter/material.dart';

class SecondScreen extends StatefulWidget {
  String user;
  Student s1;

  SecondScreen(this.user, this.s1);

  @override
  State<SecondScreen> createState() => SecondScreenState(user, s1);
}

class SecondScreenState extends State<SecondScreen> {
  String user;
  Student s1;

  SecondScreenState(this.user, this.s1);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        actions: [
          IconButton(onPressed: () => Navigator.pop(context),
              icon: Icon(Icons.arrow_back_ios))
        ],
      ),
      body: Container(
          alignment: Alignment.center,
          child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                Spacer(),
            Image.asset(s1.profilePic, width: 150, height: 100, fit: BoxFit.cover,),
            SizedBox(height: 10),
            Text(
              s1.name,
                style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: Colors.black26),),
                SizedBox(height: 10),
                     Text(
              s1.address,
                style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: Colors.black26),),
                Spacer(),
            ]
                    ),
          ),
    );
  }
}
