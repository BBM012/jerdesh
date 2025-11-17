import 'package:flutter/material.dart';

class MRoute {
  static push(context, page) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }

  static pushReplace(context, page) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  static pop(context, {data}) {
    Navigator.pop(context, data);
  }

  static top(context, page) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => page),
      (route) => false,
    );
  }
}