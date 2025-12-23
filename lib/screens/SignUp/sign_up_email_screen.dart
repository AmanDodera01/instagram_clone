import 'package:flutter/material.dart';
import 'package:instagram_clone/screens/SignUp/set_password_screen.dart';
import 'package:instagram_clone/screens/SignUp/sign_up_phone_screen.dart';

import '../../widgets/uihelper.dart';
import '../login/login.dart';

class SignUpEmailScreen extends StatelessWidget {
  TextEditingController emailcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Login()),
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
                'What’s your email address?',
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
                'Enter the email address on which you can be \ncontacted. No one will see this on your profile.',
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
              controller: emailcontroller,
              text: "Email address",
              tohide: false,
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
                  MaterialPageRoute(builder: (context) => SetPasswordScreen()),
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
          Container(
            height: 44,
            width: 360,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(30),
            ),
            child: TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SignUpPhoneScreen()),
                );
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10),
                ),
              ),
              child: Text('Sign up with phone number'),
            ),
          ),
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
