import 'package:flutter/material.dart';

class TypeWriterWithCursor extends StatefulWidget {
  final String text;
  final TextStyle style;
  const TypeWriterWithCursor({super.key, required this.text, required this.style});

  @override
  State<TypeWriterWithCursor> createState() => TypeWriterWithCursorState();
}

class TypeWriterWithCursorState extends State<TypeWriterWithCursor> {
  bool showCursor = true;

  @override
  void initState() {
    super.initState();
    Future.doWhile(() async {
      await Future.delayed(const Duration(milliseconds: 500));
      if (!mounted) return false;
      setState(() => showCursor = !showCursor);
      return true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      widget.text + (showCursor ? '|' : ''),
      style: widget.style,
    );
  }
}