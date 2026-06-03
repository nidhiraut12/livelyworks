import 'package:flutter/material.dart';
import 'package:lively_works/widgets/common.dart';

class Help extends StatefulWidget {
  const Help({super.key});

  @override
  State<Help> createState() => _HelpState();
}

class _HelpState extends State<Help> {
  static const bgColor = Color(0xffF8F9F5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: customAppBar('Help & Support'),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            color: bgColor,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: const ListTile(
              leading: Icon(
                Icons.help_outline,
                color: Color(0xffA6C940),
              ),
              title: Text("FAQs"),
              subtitle: Text("Frequently asked questions"),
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
                Icons.support_agent,
                color: Color(0xffA6C940),
              ),
              title: Text("Contact Support"),
              subtitle: Text("Get help from our team"),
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
                Icons.bug_report_outlined,
                color: Color(0xffA6C940),
              ),
              title: Text("Report a Bug"),
              subtitle: Text("Tell us about issues"),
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
                Icons.feedback_outlined,
                color: Color(0xffA6C940),
              ),
              title: Text("Send Feedback"),
              subtitle: Text("Help us improve the app"),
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
                Icons.privacy_tip_outlined,
                color: Color(0xffA6C940),
              ),
              title: Text("Privacy Policy"),
              subtitle: Text("Read our privacy policy"),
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
                Icons.info_outline,
                color: Color(0xffA6C940),
              ),
              title: Text("About App"),
              subtitle: Text("Version 1.0.0"),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
            ),
          ),
        ],
      ),
    );
  }
}