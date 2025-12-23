import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:instagram_clone/widgets/uihelper.dart';

import '../Chat/chat_screen.dart';

class HomeScreen extends StatelessWidget {
  var arrProfile = [
    {'img': 'assets/images/profile1.png', 'name': 'Your Story'},
    {'img': 'assets/images/profile2.png', 'name': 'karennne'},
    {'img': 'assets/images/profile3.png', 'name': 'zackjohn'},
    {'img': 'assets/images/profile4.png', 'name': 'kieron_d'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 88,
        backgroundColor: Colors.black12,
        leading: Icon(Icons.camera_alt_outlined),
        title: UiHelper.CustomImage(imageurl: 'Instagram_logo.png'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: UiHelper.CustomImage(imageurl: 'IGTV2.png'),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ChatScreen()),
              );
            },
            icon: UiHelper.CustomImage(imageurl: 'share.png'),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 70,
            child: Padding(
              padding: const EdgeInsets.only(left: 5.0),
              child: ListView.builder(
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(left: 15.0),
                    child: Container(
                      height: 70,
                      width: 70,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(color: Colors.red, width: 2),
                      ),
                      child: CircleAvatar(
                        radius: 35,
                        backgroundImage: AssetImage(
                          arrProfile[index]['img'].toString(),
                        ),
                      ),
                    ),
                  );
                },
                itemCount: arrProfile.length,
                scrollDirection: Axis.horizontal,
              ),
            ),
          ),
          SizedBox(
            height: 30,
            child: Padding(
              padding: const EdgeInsets.only(left: 20),
              child: ListView.builder(
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(
                      top: 8.0,
                      left: 6,
                      right: 20,
                    ),
                    child: Text(
                      arrProfile[index]['name'].toString(),
                      style: TextStyle(fontFamily: 'inter', fontSize: 12),
                    ),
                  );
                },
                itemCount: arrProfile.length,
                scrollDirection: Axis.horizontal,
              ),
            ),
          ),
          Container(
            color: Colors.black12,
            height: 65,
            width: double.infinity,
            alignment: Alignment.center,
            child: ListTile(
              leading: UiHelper.CustomImage(imageurl: 'profile5.png'),
              title: Text(
                'karennne',
                style: TextStyle(fontFamily: 'inter', fontSize: 13),
              ),
              subtitle: Text(
                'Tokyo, Japan',
                style: TextStyle(
                  fontFamily: 'inter',
                  fontSize: 11,
                  color: Color(0XFFF9F9F9),
                ),
              ),
              trailing: Icon(Icons.more_horiz_outlined),
            ),
          ),
          Container(
            height: 375,
            width: double.infinity,
            child: Image.asset('assets/images/post1.png', fit: BoxFit.cover),
            // UiHelper.CustomImage(imageurl: 'post1.png'),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: SizedBox(
              height: 40,
              width: double.infinity,
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.favorite_border, size: 26),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: UiHelper.CustomImage(imageurl: 'comment.png'),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: UiHelper.CustomImage(imageurl: 'share.png'),
                  ),
                  Spacer(),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.bookmark_border, size: 26),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 35,
            width: double.infinity,
            child: Row(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: UiHelper.CustomImage(imageurl: 'person1.png'),
                ),
                SizedBox(width: 5),
                UiHelper.CustomText(
                  text: 'Liked by',
                  color: Colors.white,
                  fontfamily: 'inter',
                  fontsize: 13,
                  fontweight: FontWeight.w400,
                ),
                SizedBox(width: 4),
                UiHelper.CustomText(
                  text: 'kieron_d',
                  color: Colors.white,
                  fontfamily: 'inter',
                  fontsize: 12,
                  fontweight: FontWeight.w600,
                ),
                SizedBox(width: 4),
                UiHelper.CustomText(
                  text: 'and',
                  color: Colors.white,
                  fontfamily: 'inter',
                  fontsize: 12,
                  fontweight: FontWeight.w400,
                ),
                SizedBox(width: 4),
                UiHelper.CustomText(
                  text: '44,686 others',
                  color: Colors.white,
                  fontfamily: 'inter',
                  fontsize: 12,
                  fontweight: FontWeight.w600,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: SizedBox(
              height: 40,
              width: double.infinity,
              child: Row(
                children: [
                  UiHelper.CustomText(
                    text:
                        'kieron_d The game in Japan was amazing and I want \nto share some photos',
                    color: Colors.white,
                    fontsize: 13,
                    fontweight: FontWeight.normal,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
