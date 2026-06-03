import 'package:flutter/material.dart';
import 'package:lively_works/widgets/common.dart';

class Accountpage extends StatefulWidget {
  const Accountpage({super.key});

  @override
  State<Accountpage> createState() => _AccountpageState();
}

class _AccountpageState extends State<Accountpage> {
  static const bgColor = Color(0xffF8F9F5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: customAppBar('Accounts'),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(25),
              boxShadow: const [
                BoxShadow(
                  color: Colors.white,
                  offset: Offset(-6, -6),
                  blurRadius: 12,
                ),
                BoxShadow(
                  color: Color(0xFFD0D3CC),
                  offset: Offset(6, 6),
                  blurRadius: 12,
                ),
              ],
            ),
            child: const Column(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Color(0xffA6C940),
                  child: Icon(
                    Icons.person,
                    size: 45,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  "Nidhi",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "nidhi@gmail.com",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          accountTile(
            Icons.edit_outlined,
            "Edit Profile",
            "Update your profile information",
          ),

          const SizedBox(height: 15),

          accountTile(
            Icons.lock_outline,
            "Change Password",
            "Update your account password",
          ),

          const SizedBox(height: 15),

          accountTile(
            Icons.phone_outlined,
            "Phone Number",
            "Manage your mobile number",
          ),

          const SizedBox(height: 15),

          accountTile(
            Icons.email_outlined,
            "Email Address",
            "Manage your email address",
          ),

          const SizedBox(height: 15),

          accountTile(
            Icons.logout,
            "Logout",
            "Sign out from your account",
          ),
        ],
      ),
    );
  }

  Widget accountTile(
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Card(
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
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
        ),
        onTap: () {},
      ),
    );
  }
}