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
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            color: bgColor,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: RadioListTile(
              activeColor: const Color(0xffA6C940),
              value: "English",
              groupValue: selectedLanguage,
              title: const Text("English"),
              subtitle: const Text("English (United States)"),
              onChanged: (value) {
                setState(() {
                  selectedLanguage = value!;
                });
              },
            ),
          ),

          const SizedBox(height: 15),

          Card(
            color: bgColor,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: RadioListTile(
              activeColor: const Color(0xffA6C940),
              value: "Hindi",
              groupValue: selectedLanguage,
              title: const Text("Hindi"),
              subtitle: const Text("हिन्दी"),
              onChanged: (value) {
                setState(() {
                  selectedLanguage = value!;
                });
              },
            ),
          ),

          const SizedBox(height: 15),

          Card(
            color: bgColor,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: RadioListTile(
              activeColor: const Color(0xffA6C940),
              value: "Marathi",
              groupValue: selectedLanguage,
              title: const Text("Marathi"),
              subtitle: const Text("मराठी"),
              onChanged: (value) {
                setState(() {
                  selectedLanguage = value!;
                });
              },
            ),
          ),

          const SizedBox(height: 15),

          Card(
            color: bgColor,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: RadioListTile(
              activeColor: const Color(0xffA6C940),
              value: "Spanish",
              groupValue: selectedLanguage,
              title: const Text("Spanish"),
              subtitle: const Text("Español"),
              onChanged: (value) {
                setState(() {
                  selectedLanguage = value!;
                });
              },
            ),
          ),

          const SizedBox(height: 15),

          Card(
            color: bgColor,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: RadioListTile(
              activeColor: const Color(0xffA6C940),
              value: "French",
              groupValue: selectedLanguage,
              title: const Text("French"),
              subtitle: const Text("Français"),
              onChanged: (value) {
                setState(() {
                  selectedLanguage = value!;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}