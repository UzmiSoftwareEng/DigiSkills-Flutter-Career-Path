import 'package:flutter/cupertino.dart';
//import 'package:flutter/material.dart';

class RowScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
       child: Row(
         mainAxisAlignment: MainAxisAlignment.end,
         crossAxisAlignment: CrossAxisAlignment.start,
         children: [
           Text ('1', style: TextStyle(fontSize: 30,),),
           Text ('2', style: TextStyle(fontSize: 30,),),
           Text ('3',  style: TextStyle(fontSize: 30,),),
         ]   //Shortcut for documentation ctrl + mouse left click
       )
    );
  }
}