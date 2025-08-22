import 'package:flutter/material.dart';
import '../components/index.dart';

class LandingPageWeb extends StatefulWidget {
  const LandingPageWeb({super.key});

  @override
  State<LandingPageWeb> createState() => _LandingPageWebState();
}

class _LandingPageWebState extends State<LandingPageWeb> {
  @override
  Widget build(BuildContext context) {
    var heightDevice = MediaQuery.of(context).size.height;

    return Scaffold(
      drawer: Drawer(),
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(
          color: Colors.pinkAccent,
          size: 34,
        ),
        title: Row(
          children: [
            Spacer(flex: 3),
            TabsWeb(title: "Home"),
            Spacer(),
            TabsWeb(title: "About"),
            Spacer(),
            TabsWeb(title: "Projects"),
            Spacer(),
            TabsWeb(title: "Contact"),
            Spacer(),
          ],
        ),
      ),
      body: ListView(
        children: [
          // Landing Page
          Container(
            height: heightDevice - 56, // AppBar height
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.pinkAccent,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                          bottomRight: Radius.circular(20),
                        ),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                      child: Text("Hello, I'm"),
                    ),
                    SizedBox(height: 15),
                    Text("Melissa Lin", style: TextStyle(
                      fontSize: 60,
                      fontWeight: FontWeight.bold,
                      color: Colors.pinkAccent,
                    )),
                    Text("Full-Stack Software Developer", style: TextStyle(
                      fontSize: 24,
                      color: Colors.pinkAccent,
                    )),
                    SizedBox(height: 15),
                    Row (
                      children: [
                        Icon(Icons.email, color: Colors.pinkAccent),
                        SizedBox(width: 10),
                        Text("melissa.lin@gmail.com", style: TextStyle(
                          color: Colors.pinkAccent,
                        )),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row (
                      children: [
                        Icon(Icons.location_pin, color: Colors.pinkAccent),
                        SizedBox(width: 10),
                        Text("Cornwall, United Kingdom", style: TextStyle(
                          color: Colors.pinkAccent,
                        )),
                      ],
                    ),
                  ],
                ),
                Container(
                  decoration: BoxDecoration(
                  shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.pinkAccent.withValues(alpha: 0.5),
                        blurRadius: 24,
                        spreadRadius: 8,
                      ),
                    ],
                ),
                child: CircleAvatar(
                  radius: 140,
                  backgroundColor: Colors.pinkAccent,
                  backgroundImage: AssetImage('assets/avatar.png'),
                  ),
                ),
              ],
            ),
          ),
          // About Me
          Container(
          )
        ],
      ),
    );
  }
}

