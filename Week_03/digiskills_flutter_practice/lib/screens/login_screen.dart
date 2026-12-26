import 'package:digiskills_flutter_practice/screens/menu_screen.dart';
import 'package:digiskills_flutter_practice/screens/signUp_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController userNameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController cnicController = TextEditingController();
  String errorMsg = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(title: Text('Login Page')),
      body: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purple, Colors.white],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: 30),
            Text(
              'Fill out your Form!',
              style: TextStyle(
                color: Colors.purple.shade100,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
            SizedBox(height: 24),
            Padding(
              padding: EdgeInsets.only(left: 33, right: 33),
              child: TextField(
                controller: userNameController,
                autofocus: true,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.person),
                  hint: Text("Enter User name!"),
                  hintStyle: TextStyle(color: Colors.black),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.purple, width: 4),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.white, width: 5),
                  ),
                ),
              ),
            ),
            SizedBox(height: 24),
            Padding(
              padding: EdgeInsets.only(left: 33, right: 33),
              child: TextField(
                controller: phoneController,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.phone),
                  hint: Text("Enter Phone Number!"),
                  hintStyle: TextStyle(color: Colors.black),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.purple, width: 4),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.white, width: 5),
                  ),
                ),
              ),
            ),
            SizedBox(height: 24),
            Padding(
              padding: EdgeInsets.only(left: 33, right: 33),
              child: TextField(
                controller: cnicController,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.phone),
                  hint: Text("Enter Your Cnic Number!"),
                  hintStyle: TextStyle(color: Colors.black),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.purple, width: 4),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.white, width: 5),
                  ),
                ),
              ),
            ),
            SizedBox(height: 24),
            InkWell(
              child: Container(
                color: Colors.purple,
                width: 70,
                height: 50,
                child: Center(child: Text('Login', style: TextStyle(color: Colors.black))),
              ),
              onTap: () => loginPage(),
            ),
            SizedBox(height: 24),
            Text(errorMsg, style: TextStyle(color: Colors.red, fontSize: 25)),
            SizedBox(height: 24),
            InkWell(
              child: Text('Sign Up'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SignUpScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void loginPage() {
    String userName = userNameController.text;
    String phone = phoneController.text;
    String cnic = cnicController.text;

    if (userName.isEmpty) {
      setState(() {
        errorMsg = "User name cannot be empty";
      });
    } else if (phone.isEmpty || phone.length != 11) {
      setState(() {
        errorMsg = "Phone number should be 11 characters";
      });
    } else if (cnic.isEmpty || cnic.length != 13) {
      setState(() {
        errorMsg = "cnic should be 13 characters";
      });
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => MenuScreen()),
      );
    }
  }
}
