import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TabsWeb extends StatefulWidget {
  final String title;
  const TabsWeb({super.key, required this.title});

  @override
  State<TabsWeb> createState() => _TabsWebState();
}

class _TabsWebState extends State<TabsWeb> {
  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (event) => 
        setState(() {
          isSelected = true;
        }),
      onExit: (event) =>
        setState(() {
          isSelected = false;
        }),
      cursor: SystemMouseCursors.click,
      child: AnimatedDefaultTextStyle(
        duration: const Duration(milliseconds: 200),
        curve: Curves.bounceInOut,
        style: isSelected
          ? GoogleFonts.dmSerifDisplay(
              color: Colors.pink,
              fontSize: 22,
              fontWeight: FontWeight.bold,
              decorationColor: Colors.pinkAccent,
            ) : GoogleFonts.dmSerifDisplay(
              color: Colors.pinkAccent,
              fontSize: 20,
            ),
        child: Text(widget.title),
      ),
    );
  }
}