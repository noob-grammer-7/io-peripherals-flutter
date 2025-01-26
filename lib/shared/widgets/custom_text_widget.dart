import 'package:flutter/material.dart';

class CustomText {
  // small text
  static small(text) {
    return Opacity(
      opacity: 0.7,
      child: Text(
        text.toString(),
        style: TextStyle(
          fontSize: 16.0,
        ),
      ),
    );
  }

  // regular text
  static regular(text) {
    return Text(
      text.toString(),
      style: TextStyle(fontSize: 18.0),
    );
  }

  // bold text
  static bold(text) {
    return Text(
      text.toString(),
      style: TextStyle(
        fontSize: 19.0,
        fontWeight: FontWeight.bold,
      ),
    );
  }

//   error text
  static error(text) {
    return Text(
      text.toString(),
      style: TextStyle(
        color: Colors.red,
        fontSize: 17.0,
      ),
    );
  }
}
