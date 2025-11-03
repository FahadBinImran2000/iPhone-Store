import 'package:flutter/material.dart';

// iPhone models data
final List<Map<String, dynamic>> iPhoneModels = [
  {
    "title": "iPhone 17",
    "subtitle": "BASE",
    "image": "assets/images/iphone_base.png",
    "gradient": [
      Color(0xFF1E3C72),
      Color(0xFF2A5298),
      Color(0xFF76b2fe),
    ],
    "titleColor": Colors.white,
    "textGradient": [
      Color(0xFFFFFFFF), // bright white
      Color(0xFF76b2fe), // sky blue
    ],
  },
  {
    "title": "iPhone 17",
    "subtitle": "AIR",
    "image": "assets/images/iphone_air.png",
    "gradient": [
      Color(0xFFFFFFFF),
      Color(0xFFdfe9f3),
      Color(0xFFbdc3c7),
    ],
    "titleColor": Colors.black,
    "textGradient": [
      Color(0xFF111111), // near black
      Color(0xFF555555), // strong gray
    ],
  },
  {
    "title": "iPhone 17",
    "subtitle": "PRO",
    "image": "assets/images/iphone_pro.png",
    "gradient": [
      Color(0xFFFF8008), // bright orange
      Color(0xFFFF512F), // deep orange-red
      Color(0xFFF09819), // golden orange
    ],
    "titleColor": Colors.white,
    "textGradient": [
      Color(0xFFFFD194), // peach highlight
      Color(0xFFFF8008), // strong orange
    ],
  },
];