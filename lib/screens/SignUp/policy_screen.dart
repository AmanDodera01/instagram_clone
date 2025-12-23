import 'package:flutter/material.dart';
import 'package:instagram_clone/screens/SignUp/date_of_birth_screen.dart';
import 'package:instagram_clone/screens/SignUp/username_screen.dart';
import 'package:instagram_clone/screens/bottomnav/bottom_nav_screen.dart';

class PolicyScreen extends StatelessWidget {
  const PolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => UsernameScreen()),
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
                'Agree to Instagram’s terms and policies',
                style: TextStyle(
                  fontFamily: 'inter',
                  fontSize: 16,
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
                'People who use our service may have uploaded your contact',
                style: TextStyle(
                  fontFamily: 'inter',
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Row(
            children: [
              SizedBox(width: 20),
              Container(
                child: Text(
                  'information to Instagram',
                  style: TextStyle(
                    fontFamily: 'inter',
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                height: 29,
                width: 100,
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    'Learn more',
                    style: TextStyle(
                      fontFamily: 'inter',
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            children: [
              SizedBox(width: 20),
              Text(
                'By tapping I agree, you agree to create an account and to ',
                style: TextStyle(
                  fontFamily: 'inter',
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Row(
            children: [
              SizedBox(width: 20),
              Container(
                child: Text(
                  'Instagram’s',
                  style: TextStyle(
                    fontFamily: 'inter',
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                height: 29,
                width: 260,
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    'Terms,Privacy policy and Cookies policy',
                    style: TextStyle(
                      fontFamily: 'inter',
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            children: [
              SizedBox(width: 20),
              Text(
                'The Privacy Policy describes the ways we can use the \ninformation we collect when you create an account. \nFor example,we use this information to provide, personalize \nand improve our products,including ads.',
                style: TextStyle(
                  fontFamily: 'inter',
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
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
                  MaterialPageRoute(builder: (context) => BottomNavScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0XFF263BF5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                'Next',
                style: TextStyle(
                  fontFamily: 'inter',
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
