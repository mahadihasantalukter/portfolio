import 'package:flutter/material.dart';
import 'package:portfolio/constans/colors.dart';
import 'package:portfolio/constans/tbut_name.dart';
import 'package:portfolio/styles/style.dart';
import 'package:portfolio/widgets/site_logo.dart';

class HeaderDesktop extends StatelessWidget {
  const HeaderDesktop({super.key, required this.onNavMenuTap});
  final Function(int) onNavMenuTap;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        // main
        height: 60.0,
        margin: EdgeInsets.symmetric(horizontal: 05.0, vertical: 10.0),
        width: double.maxFinite,
        // decoration class KheaderDecoration
        decoration: KheaderDecoration,
        child: Row(
          children: [
            SiteLogo(onTap: () {}),
            Spacer(),

            for (int i = 0; i < TBUtN.length; i++)
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: TextButton(
                  onPressed: () {
                    onNavMenuTap(i);
                  },
                  child: Text(
                    TBUtN[i],
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: themecolors.whiteprime,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
