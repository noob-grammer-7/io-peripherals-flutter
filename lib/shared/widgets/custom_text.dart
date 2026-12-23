import 'package:flutter/material.dart';

/// Text in one of the app's standard styles.
class CustomText extends StatelessWidget {
  const CustomText.small(this.text, {super.key})
    : _style = const TextStyle(fontSize: 16, height: 1.3),
      _opacity = 0.8;

  const CustomText.regular(this.text, {super.key})
    : _style = const TextStyle(fontSize: 18, height: 1.5),
      _opacity = 1;

  const CustomText.bold(this.text, {super.key})
    : _style = const TextStyle(
        fontSize: 19,
        height: 1.3,
        fontWeight: FontWeight.bold,
      ),
      _opacity = 1;

  const CustomText.error(this.text, {super.key})
    : _style = const TextStyle(color: Colors.red, fontSize: 17, height: 1.3),
      _opacity = 1;

  const CustomText.success(this.text, {super.key})
    : _style = const TextStyle(color: Colors.green, fontSize: 17, height: 1.3),
      _opacity = 1;

  final String text;
  final TextStyle _style;
  final double _opacity;

  @override
  Widget build(BuildContext context) {
    return Opacity(opacity: _opacity, child: Text(text, style: _style));
  }
}
