import 'package:flutter/material.dart';

class TextForm extends StatelessWidget {
  final String heading;
  final double width;
  final String hintText;
  final int? maxLine;
  const TextForm({super.key, required this.heading, required this.width, required this.hintText, this.maxLine});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(heading, style: TextStyle(fontSize: 16)),
        SizedBox(height: 12,),
        SizedBox(
          width: width,
          child: TextFormField(
            maxLines: maxLine,
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: const Color.fromARGB(255, 255, 255, 255)),
                borderRadius: BorderRadius.circular(8),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.pinkAccent, width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
              hintText: hintText,
              hintStyle: TextStyle(color: Colors.white54, fontSize: 14),
            ),
          ),
        ),
      ],
    );
  }
}