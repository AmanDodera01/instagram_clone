import 'package:flutter/material.dart';

import '../../widgets/uihelper.dart';
import '../login/login.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    TextEditingController usernameController = TextEditingController();

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UiHelper.CustomImage(imageurl: 'instagram_name.png'),
            SizedBox(height: 20),
            UiHelper.CustomTextField(
              controller: emailController,
              text: "Email",
              tohide: false,
              textinputtype: TextInputType.emailAddress,
            ),
            SizedBox(height: 10),
            UiHelper.CustomTextField(
              controller: passwordController,
              text: "Password",
              tohide: true,
              textinputtype: TextInputType.text,
            ),
            SizedBox(height: 10),
            UiHelper.CustomTextField(
              controller: usernameController,
              text: "Username",
              tohide: false,
              textinputtype: TextInputType.name,
            ),
            SizedBox(height: 20),
            UiHelper.CustomButton(
              callback: () {},
              text: "Sign Up",
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UiHelper.CustomText(text: 'Already have an acoount.', color: Colors.white,fontfamily: 'inter', fontsize: 14, fontweight: FontWeight.normal),
                UiHelper.CustomeTextbutton(text: 'Sign In', callback: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Login()));
                }),
              ]
            ),
          ],
        ),
      ),
    );
  }
}
