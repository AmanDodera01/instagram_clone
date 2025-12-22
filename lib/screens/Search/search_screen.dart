import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../widgets/uihelper.dart';

class SearchScreen extends StatelessWidget {
  TextEditingController searchcontroller = TextEditingController();

  var arraycont = [
    {'img': 'assets/images/image1.png'},
    {'img': 'assets/images/image2.png'},
    {'img': 'assets/images/image3.png'},
    {'img': 'assets/images/image4.png'},
    {'img': 'assets/images/image5.png'},
    {'img': 'assets/images/image6.png'},
    {'img': 'assets/images/image7.png'},
    {'img': 'assets/images/image8.png'},
    {'img': 'assets/images/image9.png'},
    {'img': 'assets/images/image10.png'},
    {'img': 'assets/images/image11.png'},
    {'img': 'assets/images/image12.png'},
    {'img': 'assets/images/image13.png'},
    {'img': 'assets/images/image14.png'},
    {'img': 'assets/images/image15.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 50),
          Row(
            children: [
              SizedBox(width: 20),
              Container(
                height: 36,
                width: 340,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color(0XFF262626),
                ),
                child: TextField(
                  controller: searchcontroller,
                  decoration: InputDecoration(
                    hintText: 'Search',
                    prefixIcon: Icon(CupertinoIcons.search, color: Colors.grey),
                    hintStyle: TextStyle(
                      fontFamily: 'inter',
                      fontSize: 16,
                      color: Colors.grey,
                      fontWeight: FontWeight.normal,
                    ),
                    border: InputBorder.none,
                  ),
                ),
              ),
              SizedBox(width: 10),
              UiHelper.CustomImage(imageurl: 'live.png'),
            ],
          ),
          SizedBox(height: 15),
          Row(
            children: [
              SizedBox(width: 15),
              Container(
                height: 32,
                width: 75,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.white24),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    UiHelper.CustomImage(imageurl: 'igtv.png'),
                    SizedBox(width: 4),
                    UiHelper.CustomText(
                      text: 'IGTV',
                      fontfamily: 'inter',
                      color: Colors.white,
                      fontsize: 14,
                      fontweight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 5),
              Container(
                height: 32,
                width: 75,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.white24),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.shopping_bag, size: 17),
                    UiHelper.CustomText(
                      text: 'Shop',
                      fontfamily: 'inter',
                      color: Colors.white,
                      fontsize: 14,
                      fontweight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 5),
              Container(
                height: 32,
                width: 75,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.white24),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    UiHelper.CustomText(
                      text: 'Style',
                      color: Colors.white,
                      fontsize: 14,
                      fontweight: FontWeight.w600,
                    ),
                  ],

                ),
              ),
              SizedBox(width: 5),
              Container(
                height: 32,
                width: 75,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.white24),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    UiHelper.CustomText(
                      text: 'Sports',
                      fontfamily: 'inter',
                      color: Colors.white,
                      fontsize: 14,
                      fontweight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 5),
              Container(
                height: 32,
                width: 53,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.white24),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    UiHelper.CustomText(
                      text: 'Auto',
                      fontfamily: 'inter',
                      color: Colors.white,
                      fontsize: 14,
                      fontweight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
            ],
          ),
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
              ),
              itemBuilder: (context, index) {
                return Container(
                  clipBehavior: Clip.antiAlias,
                  height: 124,
                  width: 124,
                  decoration: BoxDecoration(),
                  child: Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: Image.asset(
                      arraycont[index]['img']!,
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
              itemCount: arraycont.length,
            ),
          ),
        ],
      ),
    );
  }
}
