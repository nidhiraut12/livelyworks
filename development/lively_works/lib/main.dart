import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lively_works/loginpage.dart';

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
      title: 'Lively Works',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xffF8F9F5),

        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.white,
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xffF8F9F5),
          surfaceTintColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(
            color: Colors.black,
          ),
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