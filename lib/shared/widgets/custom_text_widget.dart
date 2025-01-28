import 'package:flutter/material.dart';

class CustomText {
  // small text
  static small(text) {
    return Opacity(
      opacity: 0.8,
      child: Text(
        text.toString(),
        style: TextStyle(
          fontSize: 16.0,
          height: 1.3,
        ),
      ),
    );
  }

  // regular text
  static regular(text) {
    return Text(
      text.toString(),
      style: TextStyle(
        fontSize: 18.0,
        height: 1.5,
      ),
    );
  }

  // bold text
  static bold(text) {
    return Text(
      text.toString(),
      style: TextStyle(
        fontSize: 19.0,
        height: 1.3,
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
        height: 1.3,
      ),
    );
  }

//   success text
  static success(text) {
    return Text(
      text.toString(),
      style: TextStyle(
        color: Colors.green,
        fontSize: 17.0,
        height: 1.3,
      ),
    );
  }
}
