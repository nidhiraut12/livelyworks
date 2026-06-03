import 'package:flutter/material.dart';
import 'package:lively_works/widgets/common.dart';

class Appearance extends StatefulWidget {
  const Appearance({super.key});

  @override
  State<Appearance> createState() => _AppearanceState();
}

class _AppearanceState extends State<Appearance> {
  bool darkMode = false;
  bool largeText = false;
  bool animations = true;

  static const bgColor = Color(0xffF8F9F5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: customAppBar('Appearance'),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            color: bgColor,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: SwitchListTile(
              secondary: const Icon(
                Icons.dark_mode_outlined,
                color: Color(0xffA6C940),
              ),
              title: const Text("Dark Mode"),
              subtitle: const Text("Enable dark theme"),
              value: darkMode,
              onChanged: (value) {
                setState(() {
                  darkMode = value;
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
            child: SwitchListTile(
              secondary: const Icon(
                Icons.text_fields,
                color: Color(0xffA6C940),
              ),
              title: const Text("Large Text"),
              subtitle: const Text("Increase text size"),
              value: largeText,
              onChanged: (value) {
                setState(() {
                  largeText = value;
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
            child: SwitchListTile(
              secondary: const Icon(
                Icons.animation,
                color: Color(0xffA6C940),
              ),
              title: const Text("Animations"),
              subtitle: const Text("Enable app animations"),
              value: animations,
              onChanged: (value) {
                setState(() {
                  animations = value;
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
            child: const ListTile(
              leading: Icon(
                Icons.palette_outlined,
                color: Color(0xffA6C940),
              ),
              title: Text("Theme Color"),
              subtitle: Text("Light Green"),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
            ),
          ),

          const SizedBox(height: 15),

          Card(
            color: bgColor,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: const ListTile(
              leading: Icon(
                Icons.wallpaper_outlined,
                color: Color(0xffA6C940),
              ),
              title: Text("Wallpaper"),
              subtitle: Text("Choose app background"),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
            ),
          ),
        ],
      ),
    );
  }
}