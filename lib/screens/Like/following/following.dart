import 'package:flutter/material.dart';

import '../../../widgets/uihelper.dart';

class FollowingScreen extends StatelessWidget {
  const FollowingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          SizedBox(height: 15),
          ListTile(
            leading: UiHelper.CustomImage(imageurl: 'you1.png'),
            title: Text(
              'karennne liked your photo. 1h',
              style: TextStyle(
                fontFamily: 'inter',
                fontSize: 13,
                color: Colors.white,
              ),
            ),
            trailing: UiHelper.CustomImage(imageurl: 'flw1.png'),
          ),
          SizedBox(height: 15),
          ListTile(
            leading: UiHelper.CustomImage(imageurl: 'you2.png'),
            title: Text(
              'kiero_d, zackjohn and craig_love liked joshua_l photo. 3h',
              style: TextStyle(
                fontFamily: 'inter',
                fontSize: 13,
                color: Colors.white,
              ),
            ),
            trailing: UiHelper.CustomImage(imageurl: 'flw2.png'),
          ),
          SizedBox(height: 15),
          ListTile(
            leading: UiHelper.CustomImage(imageurl: 'flwing1.png'),
            title: Text(
              'kiero_d started following craig_love. 3h',
              style: TextStyle(
                fontFamily: 'inter',
                fontSize: 13,
                color: Colors.white,
              ),
            ),
            trailing: UiHelper.CustomImage(imageurl: 'flw1.png'),
          ),
          SizedBox(height: 15),
          ListTile(
            leading: UiHelper.CustomImage(imageurl: 'flwing2.png'),
            title: Text(
              'craig_love liked 8 posts. 3h',
              style: TextStyle(
                fontFamily: 'inter',
                fontSize: 13,
                color: Colors.white,
              ),
            ),
            trailing: UiHelper.CustomImage(imageurl: 'flw1.png'),
          ),
          SizedBox(height: 15),
          ListTile(
            leading: UiHelper.CustomImage(imageurl: 'you2.png'),
            title: Text(
              'maxjacobson and zackjohn liked mis_potter’s post. 3h',
              style: TextStyle(
                fontFamily: 'inter',
                fontSize: 13,
                color: Colors.white,
              ),
            ),
            trailing: UiHelper.CustomImage(imageurl: 'flw1.png'),
          ),
          SizedBox(height: 15),
          ListTile(
            leading: UiHelper.CustomImage(imageurl: 'you2.png'),
            title: Text(
              'maxjacobson and craig_love liked martini_rond’s post. 3h',
              style: TextStyle(
                fontFamily: 'inter',
                fontSize: 13,
                color: Colors.white,
              ),
            ),
            trailing: UiHelper.CustomImage(imageurl: 'flw3.png'),
          ),
          SizedBox(height: 15),
          ListTile(
            leading: Container(
              height: 45,
              width: 45,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                border: Border.all(color: Colors.grey, width: 3),
              ),
              child: UiHelper.CustomImage(imageurl: 'you1.png'),
            ),
            title: Text(
              'maxjacobson and craig_love liked martini_rond’s post. 3h',
              style: TextStyle(
                fontFamily: 'inter',
                fontSize: 13,
                color: Colors.white,
              ),
            ),
            trailing: UiHelper.CustomImage(imageurl: 'flw4.png'),
          ),
          SizedBox(height: 15),
          ListTile(
            leading: Container(
              height: 45,
              width: 45,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                border: Border.all(color: Colors.grey, width: 3),
              ),
              child: UiHelper.CustomImage(imageurl: 'flwing3.png'),
            ),
            title: Text(
              'maxjacobson liked 3 posts. 3h',
              style: TextStyle(
                fontFamily: 'inter',
                fontSize: 13,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
