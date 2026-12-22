import 'package:digiskills_flutter_practice/screens/first_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FirstScreen(),
      theme: ThemeData(),
    )
  );
}