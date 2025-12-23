import 'package:flutter/material.dart';
import 'package:instagram_clone/screens/SignUp/sign_up_phone_screen.dart';
import 'package:instagram_clone/screens/SignUp/username_screen.dart';
import 'package:instagram_clone/widgets/uihelper.dart';

class DateOfBirthScreen extends StatelessWidget {
  TextEditingController datecontroller = TextEditingController();
  TextEditingController monthcontroller = TextEditingController();
  TextEditingController yearcontroller = TextEditingController();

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
                'What’s your date of birth?',
                style: TextStyle(
                  fontFamily: 'inter',
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            children: [
              SizedBox(width: 20),
              Text(
                'Use your own date of birth, even if this account is \nfor a business, a pet or something else, No one will \nsee this unless you choose to share it. Why do I \nneed to provide my date of birth?',
                style: TextStyle(
                  fontFamily: 'inter',
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            children: [
              SizedBox(width: 20),
              Container(
                height: 50,
                width: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Color(0XFF121212),
                ),
                child: UiHelper.CustomTextField(
                  controller: datecontroller,
                  text: '',
                  tohide: false,
                  textinputtype: TextInputType.datetime,
                ),
              ),
              SizedBox(width: 15),
              Text(
                '-',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              SizedBox(width: 15),
              Container(
                height: 50,
                width: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Color(0XFF121212),
                ),
                child: UiHelper.CustomTextField(
                  controller: monthcontroller,
                  text: '',
                  tohide: false,
                  textinputtype: TextInputType.datetime,
                ),
              ),
              SizedBox(width: 15),
              Text(
                '-',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              SizedBox(width: 15),
              Container(
                height: 50,
                width: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Color(0XFF121212),
                ),
                child: UiHelper.CustomTextField(
                  controller: yearcontroller,
                  text: '',
                  tohide: false,
                  textinputtype: TextInputType.datetime,
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Container(
            height: 45,
            width: 360,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Color(0XFF263BF5),
            ),
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => UsernameScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0XFF263BF5),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10),
                ),
              ),
              child: Text('Next'),
            ),
          ),
        ],
      ),
    );
  }
}
