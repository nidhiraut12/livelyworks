import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:zepto_clone/login_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Color(0xffF8F9F5),
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'zepto',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xffF8F9F5),

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xffF8F9F5),
          surfaceTintColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      home: const LoginPage(),
    );
  }
}