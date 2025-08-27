import 'package:flutter/material.dart';
import 'package:portfolio/constans/colors.dart';

class Customtextfield extends StatelessWidget {
  OutlineInputBorder get getInputBorder {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide.none,
    );
  }

  final TextEditingController? controller;
  final int maxlines;
  final String? hintText;
  const Customtextfield({
    super.key,
    this.controller,
    this.maxlines = 1,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: maxlines,

      style: TextStyle(color: themecolors.ScaffoldBg),
      decoration: InputDecoration(
        contentPadding: EdgeInsets.all(16),
        filled: true,
        fillColor: themecolors.whiteprime,
        focusedBorder: getInputBorder,
        enabledBorder: getInputBorder,
        border: getInputBorder,
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.black87),
      ),
    );
  }
}
