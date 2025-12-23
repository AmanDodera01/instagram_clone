import 'package:flutter/material.dart';

class UiHelper {
  static CustomImage({required String imageurl}) {
    return Image.asset('assets/images/$imageurl');
  }

  static CustomTextField({
    required TextEditingController controller,
    required String text,
    required bool tohide,
    required TextInputType textinputtype,
  }) {
    return Container(
      height: 50,
      width: 343,
      decoration: BoxDecoration(
        color: Color(0XFF121212),
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: Colors.white24),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 15),
        child: TextField(
          style: TextStyle(fontFamily: 'inter'),
          controller: controller,
          obscureText: tohide,
          keyboardType: textinputtype,
          decoration: InputDecoration(
            hintText: text,
            hintStyle: TextStyle(
              fontSize: 14,
              color: Colors.white,
              fontFamily: 'inter',
            ),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }

  static CustomText({
    required String text,
    required Color color,
    required double fontsize,
    required FontWeight fontweight,
    String? fontfamily,
  }) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontsize,
        color: color,
        fontWeight: fontweight,
        fontFamily: fontfamily ?? "inter",
      ),
    );
  }

  static CustomeTextbutton({
    required VoidCallback callback,
    required String text,
  }) {
    return TextButton(
      onPressed: callback,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          color: Color(0XFF3797EF),
          fontFamily: 'inter',
        ),
      ),
    );
  }

  static CustomButton({required VoidCallback callback, required String text}) {
    return SizedBox(
      height: 44,
      width: 343,
      child: ElevatedButton(
        onPressed: callback,
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0XFF3797EF),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontFamily: 'inter',
          ),
        ),
      ),
    );
  }
}
