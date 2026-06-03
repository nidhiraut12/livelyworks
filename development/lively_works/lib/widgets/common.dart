import 'package:flutter/material.dart';

AppBar customAppBar(String title) {
  return AppBar(
    backgroundColor: const Color.fromARGB(255, 231, 254, 164),
    elevation: 0,
    centerTitle: true,
    title: Text(
      title,
      style: const TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.bold,
        fontSize: 22,
      ),
    ),
    iconTheme: const IconThemeData(
      color: Colors.black,
    ),
  );
}
const bgColor = Color(0xffF8F9F5);
