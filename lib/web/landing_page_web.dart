import 'package:flutter/material.dart';
import 'package:typewritertext/typewritertext.dart';
import '../components/index.dart';

class Project {
  final String imagePath;
  final String title;
  final String description;

  Project({required this.imagePath, required this.title, required this.description});
}

class LandingPageWeb extends StatefulWidget {
  const LandingPageWeb({super.key});

  @override
  State<LandingPageWeb> createState() => _LandingPageWebState();
}

class _LandingPageWebState extends State<LandingPageWeb> {
  List<String> tabs = ["Home", "About", "Projects", "Contact"];
  List<String> skills = ["Flutter", "Typescript", "Vue", "Ubuntu Core"];
  final List<Project> projects = [
    Project(
      imagePath: "assets/webL.png",
      title: "Web Development",
      description: "Web Development Project Description",
    ),
    Project(
      imagePath: "assets/webL.png",
      title: "Backend Development",
      description: "Backend Development Project Description",
    ),
    Project(
      imagePath: "assets/webL.png",
      title: "Embedded Systems",
      description: "Embedded Systems Project Description",
    ),
  ];    
  @override
  Widget build(BuildContext context) {
    var heightDevice = MediaQuery.of(context).size.height;
    var widthDevice = MediaQuery.of(context).size.width;

    final controller = TypeWriterController(text: 'Full-Stack Software Developer',
      duration: const Duration(milliseconds: 80),
    );

    return Scaffold(
      drawer: Drawer(),
      appBar: AppBar(
        iconTheme: const IconThemeData(
          color: Colors.pinkAccent,
          size: 34,
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TabsWeb(title: tabs[0]),
            SizedBox(width: 40.0),
            TabsWeb(title: tabs[1]),
            SizedBox(width: 40.0),
            TabsWeb(title: tabs[2]),
            SizedBox(width: 40.0),
            TabsWeb(title: tabs[3]),
          ],
        ),
      ),
      body: ListView(
        children: [
          // Landing Page
          SizedBox(
            height: heightDevice - 56, // AppBar height
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                  shape: BoxShape.circle,
                    // boxShadow: [
                    //   BoxShadow(
                    //     color: Colors.pinkAccent.withValues(alpha: 0.5),
                    //     blurRadius: 24,
                    //     spreadRadius: 8,
                    //   ),
                    // ],
                ),
                child: CircleAvatar(
                  radius: 140.0,
                  backgroundColor: Colors.pinkAccent,
                  backgroundImage: AssetImage('assets/avatar.png'),
                  ),
                ),
                SizedBox(width: 80.0),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.pinkAccent,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20.0),
                          topRight: Radius.circular(20.0),
                          bottomRight: Radius.circular(20.0),
                        ),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 18.0, vertical: 10.0),
                      child: Text("Hello, I'm"),
                    ),
                    SizedBox(height: 12.0),
                    GradientText(
                      'Melissa Lin',
                    ),
                    TypeWriter(
                      controller: controller,
                      builder: (context, value) {
                        return TypeWriterWithCursor(
                          text: value.text,
                          style: TextStyle(
                            fontSize: 24.0,
                            color: Colors.pinkAccent,
                          ),
                        );
                      }
                    ),
                    SizedBox(height: 15.0),
                    Row (
                      children: [
                        Icon(Icons.email, color: Colors.pinkAccent),
                        SizedBox(width: 10.0),
                        Text("melissa.linsc@gmail.com", style: TextStyle(
                          color: Colors.pinkAccent,
                        )),
                      ],
                    ),
                    SizedBox(height: 10.0),
                    Row (
                      children: [
                        Icon(Icons.location_pin, color: Colors.pinkAccent),
                        SizedBox(width: 10.0),
                        Text("Cornwall, United Kingdom", style: TextStyle(
                          color: Colors.pinkAccent,
                        )),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          // About Me
          SizedBox(
            height: heightDevice/ 1.5,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  width: 500.0,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GradientText(
                        tabs[1],
                      ),
                      SizedBox(height: 20.0),
                      Text(
                        "I am a full-stack software developer with a passion for creating beautiful and functional applications. I have experience in Flutter, Dart, JavaScript, and Python. I love learning new technologies and improving my skills.",
                        style: TextStyle(
                          fontSize: 18.0,
                          height: 1.5,
                        ),
                      ),
                      Text(
                        "I Strive to write clean, maintainable, and efficient code. I am a team player and enjoy collaborating with others to create amazing products.",
                        style: TextStyle(
                          fontSize: 18.0,
                          height: 1.5,
                        ),
                      ),
                      SizedBox(height: 20.0),
                      Row(
                        children: List.generate(skills.length, (index) {
                          return Container(
                            margin: EdgeInsets.only(right: 10.0),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.pinkAccent,
                                style: BorderStyle.solid,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              skills[index],
                              style: TextStyle(
                                fontSize: 18.0,
                                height: 1.5,
                              ),
                            ),
                          );
                        }),
                      )
                    ],
                  ),
                ),
                Image.asset('assets/web.png', height: widthDevice / 1.7),
              ],
            )
          ),
          // Projects
          SizedBox(
            height: heightDevice / 1.3,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GradientText(
                  tabs[2],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(projects.length, (index) {
                    final project = projects[index];
                    return ProjectCard(
                      imagePath: project.imagePath,
                      title: project.title,
                      description: project.description,
                      fit: BoxFit.contain,
                      reverse: index % 2 == 0 ? true : false,
                    );
                  }),
                )
              ]
            ),
          ),
          // Contact
          SizedBox(
            height: heightDevice,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GradientText(tabs[3]),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextForm(
                          heading: "First Name",
                          width: (widthDevice / 1.5 - 15) / 2,
                          hintText: "Please enter your first name",
                        ),
                        SizedBox(width: 15.0,),
                        TextForm(
                          heading: "Last Name",
                          width: (widthDevice / 1.5 - 15) / 2,
                          hintText: "Please enter your last name",
                        ),
                      ],
                    ),
                    SizedBox(height: 15.0,),
                    Column(
                      children: [
                        TextForm(
                          heading: "Email",
                          width: widthDevice / 1.5,
                          hintText: "Please enter your email address",
                        ),
                        SizedBox(height: 15.0),
                        TextForm(
                          heading: "Message",
                          width: widthDevice / 1.5,
                          hintText: "Please enter your message",
                          maxLine: 8,
                        ),
                        SizedBox(height: 30.0),
                        MaterialButton(
                          elevation: 20.0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          height: 60.0,
                          minWidth: 180.0,
                          color: Colors.pinkAccent,
                          child: Text("Submit", style: TextStyle(
                            fontSize: 20.0,
                            color: Colors.white,
                          )),
                          onPressed: () {

                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ]
            ),
          ),
        ],
      ),
    );
  }
}

