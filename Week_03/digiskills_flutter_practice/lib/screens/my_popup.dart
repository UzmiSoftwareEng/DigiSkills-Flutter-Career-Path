import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';


class MyPopup extends StatefulWidget{
  State<MyPopup> createState() => MyPopupState();
}

class MyPopupState extends State<MyPopup>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My dialogs'),
        backgroundColor: Colors.blue,
      ),
      body: Container(
        child: Column(
          children: [
            ElevatedButton(onPressed: ()=> showDialog(context), child: Text('Show alert dialog') ),
            ElevatedButton(onPressed: ()=> showSnackBar(), child: Text('Show SnackBar')),
          ],
        ),
      )
    );
  }
  void showSnackBar(){
    final snackBar = SnackBar(
      /// need to set following properties for best effect of awesome_snackbar_content
      elevation: 0,
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.transparent,
      content: AwesomeSnackbarContent(
        title: 'On Snap!',
        message:
        'This is an example error message that will be shown in the body of snackbar!',

        /// change contentType to ContentType.success, ContentType.warning or ContentType.help for variants
        contentType: ContentType.failure,
      ),
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }
  void showDialog(BuildContext context){
      AwesomeDialog(
        context: context,
        dialogType: DialogType.success,
        animType: AnimType.rightSlide,
        title: 'You have Pass',
        desc: 'You are eligible',
        btnCancelOnPress: () {
          print('Ok button pressed');
          //Navigator.push
        },
        btnOkOnPress: () {
          print('Back button pressed');
          //Navigator.pop
        },
      ).show();
    }
  }