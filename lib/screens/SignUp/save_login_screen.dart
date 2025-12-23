import 'package:flutter/material.dart';
import 'package:instagram_clone/screens/SignUp/date_of_birth_screen.dart';
import 'package:instagram_clone/screens/SignUp/sign_up_phone_screen.dart';

class SaveLoginScreen extends StatelessWidget {
  const SaveLoginScreen({super.key});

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
                'Save your login info?',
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
                'We’ll save the login info for your new account, so \nyou won’t need to enter it the next time you log in',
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
                  MaterialPageRoute(builder: (context) => DateOfBirthScreen()),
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
              onPressed: () {},
              style: TextButton.styleFrom(
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10),
                ),
              ),
              child: Text('Not now'),
            ),
          ),
        ],
      ),
    );
  }
}
