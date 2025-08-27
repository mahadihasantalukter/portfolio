import 'dart:math';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:portfolio/constans/colors.dart';
import 'package:portfolio/constans/size.dart';
import 'package:portfolio/constans/smslink.dart';
// ignore: deprecated_member_use, avoid_web_libraries_in_flutter
import 'dart:js' as js;

class MainDesktop extends StatefulWidget {
  const MainDesktop({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _MainDesktopState createState() => _MainDesktopState();
}

class _MainDesktopState extends State<MainDesktop>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  final colorizeColors = [Colors.blue, Colors.blue, Colors.yellow, Colors.red];
  final colorizeTextStyle = TextStyle(fontSize: 22, fontFamily: "Horizon");

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenwidth = screenSize.width;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.0),
      height: screenSize.height / 1.6,
      constraints: BoxConstraints(minHeight: 350.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: themecolors.whiteprime,
                      width: 5.0,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green,
                        blurRadius: 20,
                        spreadRadius: 5,
                        offset: Offset(
                          5 * cos(_controller.value * 2 * pi),
                          5 * sin(_controller.value * 2 * pi),
                        ),
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      "asset/images/img1.png",
                      width: screenwidth < mindesktopwidth ? 150 : 250,
                      height: screenwidth < mindesktopwidth ? 150 : 250,
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 40),
            Text(
              "Hi",
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.w400),
            ),
            // ignore: avoid_unnecessary_containers
            Container(
              child: Column(
                children: [
                  AnimatedTextKit(
                    animatedTexts: [
                      ColorizeAnimatedText(
                        "I'm Mehedi Hasan",
                        textStyle: colorizeTextStyle,
                        colors: colorizeColors,
                      ),
                    ],
                    totalRepeatCount: 80,
                    isRepeatingAnimation: true,
                  ),
                  SizedBox(height: 5),
                  Text(
                    "A Flutter Developer",
                    style: TextStyle(fontSize: 21, fontWeight: FontWeight.w400),
                  ),
                  SizedBox(height: 5),
                  SafeArea(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: themecolors.yellow,
                        shadowColor: themecolors.green,
                        textStyle: TextStyle(
                          color: themecolors.ScaffoldBg,
                          fontSize: 22,
                          fontStyle: FontStyle.italic,
                        ),
                        shape: BeveledRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                      ),
                      onPressed: () {},
                      child: Text(
                        "Get in touch",
                        style: TextStyle(color: themecolors.black),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    js.context.callMethod('open', [Smslink.facebook]);
                  },
                  child: Image.asset("asset/images/facebook.png", width: 30),
                ),
                InkWell(
                  onTap: () {
                    js.context.callMethod('open', [Smslink.gmail]);
                  },
                  child: Image.asset("asset/images/facebook.png", width: 30),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
