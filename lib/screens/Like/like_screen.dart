import 'package:flutter/material.dart';
import 'package:instagram_clone/screens/Like/you/you.dart';

import 'following/following.dart';

class LikeScreen extends StatelessWidget {
  const LikeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          bottom: TabBar(
              indicatorColor: Colors.white,
              indicatorSize: TabBarIndicatorSize.tab,
              unselectedLabelColor: Colors.grey,
              labelColor: Colors.white,
              tabs: [
            Tab(text: 'Following'),
            Tab(text: 'You'),
          ]),
        ),
        body: TabBarView(children: [
          FollowingScreen(),
          YouScreen(),
        ]),
      ),
    );
  }
}
