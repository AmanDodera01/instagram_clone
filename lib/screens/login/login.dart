import 'package:flutter/material.dart';
import 'package:instagram_clone/screens/SignIn/sign_up_phone_screen.dart';
import 'package:instagram_clone/screens/Signup/signup_screen.dart';
import '../../widgets/uihelper.dart';
import '../bottomnav/bottom_nav_screen.dart';

class Login extends StatelessWidget {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UiHelper.CustomImage(imageurl: "instagram_name.png"),
            SizedBox(height: 20),
            UiHelper.CustomTextField(
              controller: emailController,
              text: "Email",
              tohide: false,
              textinputtype: TextInputType.emailAddress,
            ),
            SizedBox(height: 15),
            UiHelper.CustomTextField(
              controller: passwordController,
              text: "Password",
              tohide: true,
              textinputtype: TextInputType.visiblePassword,
            ),
            SizedBox(height: 20),
            UiHelper.CustomButton(
              callback: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => BottomNavScreen()),
                );
              },
              text: "Log In",
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: EdgeInsets.only(right: 23),
                  child: UiHelper.CustomeTextbutton(
                    text: "Forgot password?",
                    callback: () {},
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.facebook, color: Color(0XFF3797EF)),
                UiHelper.CustomeTextbutton(
                  text: "Log in with Facebook",
                  callback: () {},
                ),
              ],
            ),
            // SizedBox(
            //   height: 10,
            // ),
            // Text(
            //   "OR",
            //   style: TextStyle(fontFamily: 'inter',color: Colors.grey,fontSize: 12, fontWeight: FontWeight.w400),
            // ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Don't have an account?",
                  style: TextStyle(
                    fontFamily: 'inter',
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
                UiHelper.CustomeTextbutton(
                  text: "Sign Up",
                  callback: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => SignupScreen()),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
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
                MaterialPageRoute(builder: (context) => SignUpPhoneScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(40),
                side: BorderSide(color: Color(0XFF3897F0)),
              ),
              backgroundColor: Color(0XFF121212),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(width: 10),
                Text(
                  'Create an account',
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
