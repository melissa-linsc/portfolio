import 'package:flutter/material.dart';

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
          ? TextStyle(
              fontSize: 22.0,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            )
          : TextStyle(
              fontSize: 20.0,
              color: Colors.white,
            ),
        child: Text(widget.title),
      ),
    );
  }
}