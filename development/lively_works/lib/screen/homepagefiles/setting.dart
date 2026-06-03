import 'package:flutter/material.dart';
import 'package:lively_works/screen/setpages/accountpage.dart';
import 'package:lively_works/screen/setpages/appearance.dart';
import 'package:lively_works/screen/setpages/help.dart';
import 'package:lively_works/screen/setpages/language.dart';
import 'package:lively_works/screen/setpages/notify.dart';
import 'package:lively_works/screen/setpages/privacy.dart';
import 'package:lively_works/widgets/common.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  static const bgColor = Color(0xffF8F9F5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: customAppBar('Settings'),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          setlist(
            icon: Icons.person_outline,
            str: "Accounts",
            stv: "Manage your account settings",
            onTap: () {
              Navigator.push(context,
               MaterialPageRoute(builder: (context) => Accountpage()));
            },
          ),

          const SizedBox(height: 15),

          setlist(
            icon: Icons.notifications_outlined,
            str: "Notifications",
            stv: "Manage notification preferences",
            onTap: () {
              Navigator.push(context,
              MaterialPageRoute(builder: (context) => Notify()));
            },
          ),

          const SizedBox(height: 15),

          setlist(
            icon: Icons.lock_outline,
            str: "Privacy & Security",
            stv: "Control privacy and security",
            onTap: () {
               Navigator.push(context,
              MaterialPageRoute(builder: (context) => Privacy()));
            },
          ),

          const SizedBox(height: 15),

          setlist(
            icon: Icons.palette_outlined,
            str: "Appearance",
            stv: "Customize app appearance",
            onTap: () {
              Navigator.push(context,
           MaterialPageRoute(builder: (context) => Appearance()));
            },
          ),

          const SizedBox(height: 15),

          setlist(
            icon: Icons.language_outlined,
            str: "Language",
            stv: "Choose your preferred language",
            onTap: () {
              Navigator.push(context,
              MaterialPageRoute(builder: (context) => Language()));
            },
          ),

          const SizedBox(height: 15),

          setlist(
            icon: Icons.help_outline,
            str: "Help & Support",
            stv: "Get help and contact support",
            onTap: () {
              Navigator.push(context,
               MaterialPageRoute(builder: (context) => Help()));
            },
          ),
        ],
      ),
    );
  }

  Widget setlist({
    required IconData icon,
    required String str,
    required String stv,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Card(
        color: bgColor,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: ListTile(
          leading: Icon(
            icon,
            color: const Color(0xffA6C940),
          ),
          title: Text(str),
          subtitle: Text(stv),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        ),
      ),
    );
  }
}