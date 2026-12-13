import 'package:flutter/material.dart';
import 'package:flutter_practice/Screens/dashboard_screen.dart';
import 'package:flutter_practice/Screens/padding_sizedbox.dart';
import 'package:flutter_practice/Screens/randomizer.dart';

void main() {
  runApp(
    MaterialApp(
      home: Randomizer(),
      theme: ThemeData(),
    )
  );
}