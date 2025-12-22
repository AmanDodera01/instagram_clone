import 'dart:async';

import 'package:flutter/material.dart';
import 'package:instagram_clone/widgets/uihelper.dart';

import '../login/login.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Login()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UiHelper.CustomImage(imageurl: 'logo.png'),
            const SizedBox(height: 10),
            UiHelper.CustomImage(imageurl: 'instagram_name.png'),
          ],
        ),
      ),
    );
  }
}
