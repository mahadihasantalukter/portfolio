class ProjectItems {
  final String image;
  final String title;
  final String subtitle;

  // ignore: prefer_typing_uninitialized_variables
  static var project;
  ProjectItems({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}

List<ProjectItems> workproject = [
  ProjectItems(
    image: "asset/project/calculator.png",
    title: "Calculator App",
    subtitle:
        "This is a comprehensive Calculator app for Windows macOS and android ",
  ),
  ProjectItems(
    image: "asset/project/game.jpg",
    title: "Tic Tac Toe App",
    subtitle:
        "This is a comprehensive Calculator app for Windows macOS and android ",
  ),
  ProjectItems(
    image: "asset/project/notepad.png",
    title: "Notepad App",
    subtitle:
        "This is a comprehensive Calculator app for Windows macOS and android ",
  ),
];
