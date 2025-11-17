// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:jerdesh_moscow/ui/pages/utils/color.dart';

class Mbutton extends StatelessWidget {
  final Function() onTap;
  final String text;
  // final bool full;
  const Mbutton({
    super.key,
    required this.onTap,
    required this.text,
    // this.full = true,
  });
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
          width: 400,
          height: 50,
          decoration: BoxDecoration(
            color: Color.fromRGBO(25, 95, 224, 1),
            borderRadius: BorderRadius.circular(32),
          ),
          child: Center(
            child: Text(
              text,
            ),
          )),
    );
  }
}
