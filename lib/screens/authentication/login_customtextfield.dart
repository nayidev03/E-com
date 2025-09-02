import 'package:flutter/material.dart';

import '../../constants/color_property.dart';

class CustomTextField extends StatelessWidget {

  final TextEditingController controller;
  final String hintText;
  const CustomTextField({super.key , required this.controller , required this.hintText});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
          hintText: hintText,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: grey),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: errorRed),
          ),
          // border: OutlineInputBorder(
          //   borderRadius: BorderRadius.circular(15),
          // )
      ),
    );
  }
}
