import 'package:flutter/material.dart';

class AppTextStyle {
  AppTextStyle._();
  static const TextStyle title = TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 16,
    color: Colors.black,
  );

  static const TextStyle author = TextStyle(
    fontSize: 12,
    color: Colors.black,
  );

  static const TextStyle body = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
}