import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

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
        Text(heading, style: TextStyle(fontSize: 16.0)),
        SizedBox(height: 12.0),
        SizedBox(
          width: width,
          child: TextFormField(
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9\s.,@]')),
            ],
            maxLines: maxLine,
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: const Color.fromARGB(255, 255, 255, 255)),
                borderRadius: BorderRadius.circular(8.0),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.pinkAccent, width: 2.0),
                borderRadius: BorderRadius.circular(8.0),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.red, width: 2.0),
                borderRadius: BorderRadius.circular(8.0),
              ),
              hintText: hintText,
              hintStyle: TextStyle(color: Colors.white54, fontSize: 14.0),
            ),
            validator: (text) {
              if (RegExp("\\bpaulina\\b", caseSensitive: false).hasMatch(text.toString())) {
                return "match found";
              }
              return null;
            },
          ),
        ),
      ],
    );
  }
}