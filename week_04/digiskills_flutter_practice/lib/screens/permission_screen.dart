import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:awesome_dialog/awesome_dialog.dart';

class PermissionScreen extends StatefulWidget {
  @override
  State<PermissionScreen> createState() => _PermissionScreenState();
}

class _PermissionScreenState extends State<PermissionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Permissions")),
      body: Container(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () => micPermission(),
              child: Text("Get Microphone Permission"),
            ),
            SizedBox(height: 8,),
            ElevatedButton(
              onPressed: () => cameraPermission(),
              child: Text("Get Camera Permission"),
            ),
            SizedBox(height: 8,),
            ElevatedButton(
              onPressed: () => locationPermission(),
              child: Text("Get Location Permission"),
            ),
          ],
        ),
      ),
    );
  }
  void cameraPermission() async {
    PermissionStatus status = await Permission.camera.status;
    if (status.isGranted) {
      AwesomeDialog(
        context: context,
        dialogType: DialogType.success,
        animType: AnimType.rightSlide,
        title: 'Permission',
        desc: 'You Can use Camera',
        btnCancelOnPress: () {},
        btnOkOnPress: () {},
      ).show();
    }else if(status.isDenied){
      status = await  Permission.camera.request();
    }else if(status.isPermanentlyDenied){
      await openAppSettings();
    }
  }
  void locationPermission() async {
    PermissionStatus status = await Permission.location.status;
    if (status.isGranted) {
      AwesomeDialog(
        context: context,
        dialogType: DialogType.success,
        animType: AnimType.rightSlide,
        title: 'Permission',
        desc: 'You Can use location',
        btnCancelOnPress: () {},
        btnOkOnPress: () {},
      ).show();
    }else if(status.isDenied){
      status = await  Permission.location.request();
    }else if(status.isPermanentlyDenied){
      await openAppSettings();
    }
  }
  void micPermission() async {
    PermissionStatus status = await Permission.microphone.status;
    if (status.isGranted) {
      AwesomeDialog(
        context: context,
        dialogType: DialogType.success,
        animType: AnimType.rightSlide,
        title: 'Permission',
        desc: 'You Can use Microphone',
        btnCancelOnPress: () {},
        btnOkOnPress: () {},
      ).show();
    }else if(status.isDenied){
      status = await  Permission.microphone.request();
    }else if(status.isPermanentlyDenied){
      await openAppSettings();
    }
  }
}
