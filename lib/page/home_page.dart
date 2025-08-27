import 'package:flutter/material.dart';
import 'package:portfolio/constans/colors.dart';
import 'package:portfolio/constans/size.dart';

import 'package:portfolio/page/skill_mobile.dart';
import 'package:portfolio/widgets/contactsection.dart';

import 'package:portfolio/widgets/footer.dart';
import 'package:portfolio/widgets/header_desktop.dart';
import 'package:portfolio/widgets/main_desktop.dart';
import 'package:portfolio/widgets/project_desktop.dart';
import 'package:portfolio/widgets/skill_desktop.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  final scrollController = ScrollController();
  final List<GlobalKey> navbar = List.generate(4, (index) => GlobalKey());

  void scrollTosection(int navIndex) {
    if (navIndex == 4) {
      // open a blog page
      return;
    }
    final Key = navbar[navIndex];
    Scrollable.ensureVisible(
      Key.currentContext!,
      duration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenwidth = screenSize.width;
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Scaffold(
            key: scaffoldKey,
            backgroundColor: themecolors.ScaffoldBg,

            body: SingleChildScrollView(
              controller: scrollController,
              scrollDirection: Axis.vertical,
              child: Column(
                children: [
                  SizedBox(key: navbar.first),

                  HeaderDesktop(
                    onNavMenuTap: (int navIndex) {
                      scrollTosection(navIndex);
                    },
                  ),

                  // Animated Profile Section
                  MainDesktop(),
                  //skill
                  Container(
                    key: navbar[1],
                    width: screenwidth,
                    padding: EdgeInsets.fromLTRB(25, 20, 25, 60),

                    color: themecolors.bgLight1,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "What I can do",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: themecolors.whiteprime,
                          ),
                        ),
                        SizedBox(height: 50),
                        //paltforms and skill section
                        if (constraints.maxWidth >= kmendesktopwidth)
                          SkillDesktop()
                        else
                          SkillMobile(),
                      ],
                    ),
                  ),
                  SizedBox(height: 30),
                  ProjectDesktop(key: navbar[2]),
                  SizedBox(height: 30),
                  Contactsection(key: navbar[3]),
                  SizedBox(height: 30),
                  Footer(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
