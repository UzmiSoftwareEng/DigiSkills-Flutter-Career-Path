import 'package:digiskills_flutter_practice/onePageApp/home_screen.dart';
import 'package:digiskills_flutter_practice/onePageApp/parent_screen.dart';
import 'package:digiskills_flutter_practice/screens/first_screen.dart';
import 'package:digiskills_flutter_practice/screens/my_popup.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ParentScreen(),
      theme: ThemeData(),
    )
  );
}