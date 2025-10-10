import 'package:flutter/material.dart';

class GradientText extends StatelessWidget {
  GradientText(
    this.text, {
    super.key,
    Gradient? gradient,
    TextStyle? style,
  })  : gradient = gradient ??
            LinearGradient(
              colors: [
                Colors.blueAccent.shade400,
                Colors.pinkAccent,
              ],
            ),
        style = style ??
            const TextStyle(
              fontSize: 70.0,
              fontWeight: FontWeight.bold,
            );

  final String text;
  final TextStyle? style;
  final Gradient gradient;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => gradient.createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      child: Text(text, style: style),
    );
  }
}