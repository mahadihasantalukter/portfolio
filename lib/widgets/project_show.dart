import 'package:flutter/material.dart';
import 'package:portfolio/constans/colors.dart' show themecolors;
import 'package:portfolio/constans/project_items.dart';

class ProjectShow extends StatelessWidget {
  final ProjectItems project;
  const ProjectShow({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      height: 280,
      width: 270,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: themecolors.bgLight1,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(project.image, height: 140, width: 250),

          Padding(
            padding: const EdgeInsets.fromLTRB(12, 15, 12, 12),
            child: Text(
              project.title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: themecolors.whiteprime,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Text(
              project.subtitle,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: themecolors.whitesecondery,
                fontSize: 14,
              ),
            ),
          ),
          Spacer(),
          Container(
            color: themecolors.bgLight2,
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Text(
                  "Availavle on",
                  style: TextStyle(color: themecolors.yellow, fontSize: 10),
                ),
                Spacer(),

                InkWell(
                  onTap: () {},
                  child: Image.asset("asset/images/android.png", width: 19),
                ),

                Padding(
                  padding: const EdgeInsets.only(left: 6),
                  child: InkWell(
                    onTap: () {},
                    child: Image.asset("asset/images/apple.png", width: 19),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(left: 6),
                  child: InkWell(
                    onTap: () {},
                    child: Image.asset("asset/images/windows.png", width: 17),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
    //  work project card
  }
}
