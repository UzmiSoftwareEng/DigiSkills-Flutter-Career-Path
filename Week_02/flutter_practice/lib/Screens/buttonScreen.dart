import 'package:flutter/material.dart';

class Buttonscreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.grey,
        child: Column(
          children: [
            SizedBox(height: 70),
            ElevatedButton(
              onPressed: () => myFuction(),
              child: Text('Clicked here'),
            ),
            ElevatedButton(onPressed: () => foggy(), child: Icon(Icons.foggy)),
            InkWell(
              child: Container(
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
              onTap: () => tap(),
              onDoubleTap: () => doubleTap(),
              onLongPress: () => longTap(),
            ),
          ],
        ),
      ),
    );
  }

  //Backend code start from here
  void tap() {
    print('Tap');
  }
  void doubleTap(){
    print('Double Tap');
  }
  void longTap() {
    print('Long Tap');
  }

void foggy() {
    print('Foggy button pressed');
  }

  void myFuction() {
    print('Message from user defined function');
  }
}
