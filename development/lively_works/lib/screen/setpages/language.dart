import 'package:flutter/material.dart';
import 'package:lively_works/widgets/common.dart';

class Language extends StatefulWidget {
  const Language({super.key});

  @override
  State<Language> createState() => _LanguageState();
}

class _LanguageState extends State<Language> {
  static const bgColor = Color(0xffF8F9F5);

  String selectedLanguage = "English";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: customAppBar('Language'),
      body: RadioGroup<String>(
        groupValue: selectedLanguage,
        onChanged: (value) {
          setState(() {
            selectedLanguage = value ?? selectedLanguage;
          });
        },
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Card(
              color: bgColor,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: const RadioListTile<String>(
                activeColor: Color(0xffA6C940),
                value: "English",
                title: Text("English"),
                subtitle: Text("English (United States)"),
              ),
            ),

            const SizedBox(height: 15),

            Card(
              color: bgColor,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: const RadioListTile<String>(
                activeColor: Color(0xffA6C940),
                value: "Hindi",
                title: Text("Hindi"),
                subtitle: Text("हिन्दी"),
              ),
            ),

            const SizedBox(height: 15),

            Card(
              color: bgColor,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: const RadioListTile<String>(
                activeColor: Color(0xffA6C940),
                value: "Marathi",
                title: Text("Marathi"),
                subtitle: Text("मराठी"),
              ),
            ),

            const SizedBox(height: 15),

            Card(
              color: bgColor,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: const RadioListTile<String>(
                activeColor: Color(0xffA6C940),
                value: "Spanish",
                title: Text("Spanish"),
                subtitle: Text("Español"),
              ),
            ),

            const SizedBox(height: 15),

            Card(
              color: bgColor,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: const RadioListTile<String>(
                activeColor: Color(0xffA6C940),
                value: "French",
                title: Text("French"),
                subtitle: Text("Français"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
