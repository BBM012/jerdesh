import 'package:flutter/material.dart';

class Mroute{
  static void push(context,page){
    Navigator.push(context, MaterialPageRoute(builder: (context)=>page));
  }
  static void replace(context, page){
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>page));
  }
  static void pop(context,{data}){
    Navigator.pop(context,data);
  }
}