import 'package:flutter/material.dart';
import 'package:instagram_clone/widgets/uihelper.dart';

class YouScreen extends StatelessWidget {
  const YouScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Container(
            height: 48,
            width: double.infinity,
            color: Colors.black,
            child: Padding(
              padding: const EdgeInsets.only(top: 12,left: 20),
              child: Text('Follow Request',style: TextStyle(fontFamily: 'inter',fontSize: 15,color: Color(0XFFF9F9F9)),),
            ),
          ),
          SizedBox(height: 10,),
          Container(
            height: 106,
            width: double.infinity,
            color: Colors.black,
            child: Column(
              children: [
                SizedBox(height: 10,),
                Row(
                  children: [
                    SizedBox(width: 20,),
                    Text('New',style: TextStyle(fontFamily: 'inter',fontSize: 15,color: Color(0XFFF9F9F9)),),
                  ],
                ),
                SizedBox(height: 10,),
                ListTile(
                  leading: UiHelper.CustomImage(imageurl: 'you1.png'),
                  title: Text('karennne liked your photo. 1h',style: TextStyle(fontFamily: 'inter',fontSize: 13,color: Colors.white),),
                  trailing: UiHelper.CustomImage(imageurl: 'youimg1.png'),
                )
              ],
            ),
          ),
          SizedBox(height: 10,),
          Container(
            height: 106,
            width: double.infinity,
            color: Colors.black,
            child: Column(
              children: [
                SizedBox(height: 10,),
                Row(
                  children: [
                    SizedBox(width: 20,),
                    Text('Today',style: TextStyle(fontFamily: 'inter',fontSize: 15,color: Color(0XFFF9F9F9)),),
                  ],
                ),
                SizedBox(height: 10,),
                ListTile(
                  leading: UiHelper.CustomImage(imageurl: 'you2.png'),
                  title: Text('kiero_d, zackjohn and 26 others liked your photo. 3h',style: TextStyle(fontFamily: 'inter',fontSize: 13,color: Colors.white),),
                  trailing: UiHelper.CustomImage(imageurl: 'youimg1.png'),
                )
              ],
            ),
          ),

          SizedBox(height: 10,),
          Row(
            children: [
              SizedBox(width: 20,),
              Text('This Week',style: TextStyle(fontFamily: 'inter',fontSize: 15,color: Color(0XFFF9F9F9)),),
            ],
          ),
          SizedBox(height: 10,),
          ListTile(
            leading: UiHelper.CustomImage(imageurl: 'you3.png'),
            title: Text('craig_love mentioned you in a comment: @jacob_w exactly.. \n💫 2d',style: TextStyle(fontFamily: 'inter',fontSize: 13,color: Colors.white),),
            trailing: UiHelper.CustomImage(imageurl: 'youimg2.png'),
          ),
          SizedBox(height: 10,),
          ListTile(
            leading: UiHelper.CustomImage(imageurl: 'you4.png'),
            title: Text('martini_rond started following you. 3d',style: TextStyle(fontFamily: 'inter',fontSize: 13,color: Colors.white),),
            trailing: SizedBox(
              height: 30,
              width: 110,
              child: OutlinedButton(onPressed: (){},
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                  ),
                  child: Text('Message',style: TextStyle(fontFamily: 'inter',fontSize: 13,color: Colors.white),)),
            ),
          ),
          SizedBox(height: 10,),
          ListTile(
            leading: UiHelper.CustomImage(imageurl: 'you5.png'),
            title: Text('maxjacobson started following you. 3d',style: TextStyle(fontFamily: 'inter',fontSize: 13,color: Colors.white),),
            trailing: SizedBox(
              height: 30,
              width: 110,
              child: OutlinedButton(onPressed: (){},
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                  ),
                  child: Text('Message',style: TextStyle(fontSize: 13,color: Colors.white),)),
            ),
          ),
          SizedBox(height: 10,),
          ListTile(
            leading: UiHelper.CustomImage(imageurl: 'you6.png'),
            title: Text('maxjacobson started following you. 3d',style: TextStyle(fontFamily: 'inter',fontSize: 13,color: Colors.white),),
            trailing: SizedBox(
              height: 30,
              width: 110,
              child: OutlinedButton(onPressed: (){},
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Color(0XFF3797EF),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                  ),
                  child: Text('Follow',style: TextStyle(fontFamily: 'inter',fontSize: 13,color: Colors.white),)),
            ),
          ),

        ],
      ),
    );
  }
}
