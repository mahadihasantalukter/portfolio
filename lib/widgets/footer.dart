import 'package:flutter/material.dart';
import 'package:portfolio/constans/colors.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 20),
      width: double.maxFinite,
      color: themecolors.bgLight1,
      alignment: Alignment.center,
      child: Text(
        "Made by Mehedi Hasan with Flutter 3.10",
        style: TextStyle(
          color: themecolors.whiteprime,
          fontWeight: FontWeight.w400,
          fontSize: 18,
        ),
      ),
    );
  }
}
