import 'package:flutter/material.dart';
import 'package:instagram_clone/screens/SignUp/policy_screen.dart';
import 'package:instagram_clone/widgets/uihelper.dart';

import 'date_of_birth_screen.dart';

class UsernameScreen extends StatelessWidget {
  TextEditingController usernamecontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => DateOfBirthScreen()),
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
                'Create a username',
                style: TextStyle(
                  fontSize: 16,
                  fontFamily: 'inter',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            children: [
              SizedBox(width: 20),
              Text(
                'Add a username or use our suggestion. You can \nchange this at any time',
                style: TextStyle(
                  fontSize: 13,
                  fontFamily: 'inter',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Container(
            height: 50,
            width: 360,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: Color(0XFF121212),
            ),
            child: UiHelper.CustomTextField(
              controller: usernamecontroller,
              text: 'Username',
              tohide: false,
              textinputtype: TextInputType.name,
            ),
          ),
          SizedBox(height: 20),
          Container(
            height: 45,
            width: 360,
            decoration: BoxDecoration(
              color: Color(0XFF263BF5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => PolicyScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0XFF263BF5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10),
                ),
              ),
              child: Text(
                'Next',
                style: TextStyle(fontFamily: 'inter', color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
