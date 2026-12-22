import 'package:digiskills_flutter_practice/onePageApp/alarm_screen.dart';
import 'package:digiskills_flutter_practice/onePageApp/home_screen.dart';
import 'package:digiskills_flutter_practice/onePageApp/setting_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ParentScreen extends StatefulWidget{
  State<ParentScreen> createState() => ParentScreenState();
}

class ParentScreenState extends State<ParentScreen> {
  int selectedItem = 2;
  int number = 1234;
  String name = 'Uzma Mumtaz';
  List<Widget> screens = [
    HomeScreen(1234),
    SettingScreen("Uzma Mumtaz is a good student"),
    AlarmScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange.shade300,
      ),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index)=> changeTab(index),
        currentIndex: selectedItem,
        selectedItemColor: Colors.white,
        backgroundColor: Colors.orange.shade300,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Setting"),
          BottomNavigationBarItem(icon: Icon(Icons.alarm), label: "Alarm"),
        ],
      ),
      body: screens[selectedItem],
    );
  }
  void changeTab(int index){
    setState(() {
      selectedItem = index;
    });
  }
}