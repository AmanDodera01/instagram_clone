import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../bottomnav/bottom_nav_screen.dart';

class ChatScreen extends StatelessWidget {
  TextEditingController searchcontroller = TextEditingController();

  var chatarray = [
    {
      'img': 'chat1.png',
      'name': 'joshua_l',
      'lastmsg': 'Have a nice day, bro!',
    },
    {
      'img': 'chat2.png',
      'name': 'karennne',
      'lastmsg': 'I heard this is a good movie, s…',
    },
    {
      'img': 'chat3.png',
      'name': 'martini_rond',
      'lastmsg': 'See you on the next meeting!',
    },
    {'img': 'chat4.png', 'name': 'andrewww_', 'lastmsg': 'Sounds good 😂😂😂'},
    {
      'img': 'chat5.png',
      'name': 'kiero_d',
      'lastmsg': 'The new design looks cool, b…',
    },
    {'img': 'chat6.png', 'name': 'maxjacobson', 'lastmsg': 'Thank you, bro!'},
    {
      'img': 'chat7.png',
      'name': 'jamie.franco',
      'lastmsg': 'Yeap, I am going to travel in To…',
    },
    {
      'img': 'chat8.png',
      'name': 'm_humphrey',
      'lastmsg': 'Instagram UI is pretty good',
    },
    {
      'img': 'chat3.png',
      'name': 'martini_rond',
      'lastmsg': 'See you on the next meeting!',
    },
    {'img': 'chat4.png', 'name': 'andrewww_', 'lastmsg': 'Sounds good 😂😂😂'},
    {
      'img': 'chat5.png',
      'name': 'kiero_d',
      'lastmsg': 'The new design looks cool, b…',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 60,
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => BottomNavScreen()),
            );
          },
          icon: Icon(CupertinoIcons.back),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'aman_dodera',
              style: TextStyle(
                fontSize: 16,
                fontFamily: 'inter',
                fontWeight: FontWeight.w600,
                color: Color(0XFFF9F9F9),
              ),
            ),
            IconButton(onPressed: () {}, icon: Icon(Icons.keyboard_arrow_down)),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.add, size: 28)),
        ],
      ),
      body: Column(
        children: [
          Row(
            children: [
              SizedBox(width: 20),
              Container(
                height: 40,
                width: 380,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color(0XFF262626),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 1),
                  child: TextField(
                    controller: searchcontroller,
                    decoration: InputDecoration(
                      hintText: "Search",
                      hintStyle: TextStyle(
                        fontFamily: 'inter',
                        color: Colors.grey,
                      ),
                      prefixIcon: Icon(
                        Icons.search_outlined,
                        color: Colors.grey,
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    radius: 25,
                    backgroundImage: AssetImage(
                      "assets/images/${chatarray[index]['img'].toString()}",
                    ),
                  ),
                  title: Text(
                    chatarray[index]['name'].toString(),
                    style: TextStyle(
                      fontFamily: 'inter',
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    chatarray[index]['lastmsg'].toString(),
                    style: TextStyle(
                      fontSize: 13,
                      fontFamily: 'inter',
                      fontWeight: FontWeight.w400,
                      color: Colors.grey,
                    ),
                  ),
                  trailing: IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.camera_alt_outlined, color: Colors.grey),
                  ),
                );
              },
              itemCount: chatarray.length,
            ),
          ),
        ],
      ),
      floatingActionButton: Container(
        height: 60,
        width: double.infinity,
        color: Color(0XFF121212),
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(backgroundColor: Color(0XFF121212)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.camera_alt_outlined, color: Color(0XFF3897F0)),
              SizedBox(width: 10),
              Text(
                'Camera',
                style: TextStyle(fontFamily: 'inter', color: Color(0XFF3897F0)),
              ),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
    );
  }
}
