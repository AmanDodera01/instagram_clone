import 'package:flutter/material.dart';
import 'package:instagram_clone/screens/SignUp/save_login_screen.dart';
import 'package:instagram_clone/screens/SignUp/sign_up_phone_screen.dart';
import 'package:instagram_clone/screens/login/login.dart';

import '../../widgets/uihelper.dart';

class SetPasswordScreen extends StatelessWidget {
  TextEditingController passwordcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SignUpPhoneScreen()),
            );
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
      ),
      body: Column(
        children: [
          Row(
            children: [
              SizedBox(width: 20),
              Text(
                'Create a password',
                style: TextStyle(
                  fontSize: 16,
                  fontFamily: 'inter',
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            children: [
              SizedBox(width: 20),
              Text(
                'Create a password with at least 6 letters or \nnumbers. It should be something that others can’t \nguess.',
                style: TextStyle(
                  fontSize: 13,
                  fontFamily: 'inter',
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Container(
            height: 50,
            width: 360,
            decoration: BoxDecoration(
              color: Color(0XFF121212),
              borderRadius: BorderRadius.circular(5),
            ),
            child: UiHelper.CustomTextField(
              controller: passwordcontroller,
              text: "Password",
              tohide: true,
              textinputtype: TextInputType.emailAddress,
            ),
          ),
          SizedBox(height: 20),
          Container(
            height: 44,
            width: 360,
            decoration: BoxDecoration(
              color: Color(0XFF263BF5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => SaveLoginScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Color(0XFF263BF5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10),
                ),
              ),
              child: Text('Next'),
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(left: 10),
        child: Container(
          height: 50,
          width: 380,
          color: Color(0XFF121212),
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Login()),
              );
            },
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(5),
              ),
              backgroundColor: Color(0XFF121212),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(width: 10),
                Text(
                  'I already have an account',
                  style: TextStyle(
                    fontFamily: 'inter',
                    color: Color(0XFF3897F0),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
