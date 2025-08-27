import 'package:flutter/material.dart';

import 'package:portfolio/constans/colors.dart';
import 'package:portfolio/constans/size.dart';

import 'package:portfolio/widgets/customtextfield.dart';



class Contactsection extends StatelessWidget {
  Row buildnameEmailfieldDesktop() {
    return Row(
      children: [
        Flexible(child: Customtextfield(hintText: "Your Name")),
        SizedBox(width: 15),
        Flexible(child: Customtextfield(hintText: "Your Email")),
      ],
    );
  }

  Column buildnameEmailfieldMobile() {
    return Column(
      children: [
        Flexible(child: Customtextfield(hintText: "Your Name")),
        SizedBox(height: 15),
        Flexible(child: Customtextfield(hintText: "Your Email")),
      ],
    );
  }

  const Contactsection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(25, 20, 25, 60),
      color: themecolors.bgLight1,
      child: Column(
        children: [
          Text(
            "Get in Touch",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 24,
              color: themecolors.whiteprime,
            ),
          ),
          SizedBox(height: 50),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 700, maxHeight: 100),
            child: LayoutBuilder(
              // ignore: avoid_types_as_parameter_names, non_constant_identifier_names
              builder: (context, Constraints) {
                if (Constraints.maxWidth >= kmendesktopwidth) {
                  return buildnameEmailfieldDesktop();
                }
                return buildnameEmailfieldMobile();
              },
            ),
          ),
          SizedBox(height: 15),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 700),
            child: Customtextfield(hintText: "Your Massage", maxlines: 15),
          ),
          SizedBox(height: 15),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 700),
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
          SizedBox(height: 30),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 300),
            child: Divider(),
          ),
          SizedBox(height: 15),
          
        ],
      ),
    );
  }
}
