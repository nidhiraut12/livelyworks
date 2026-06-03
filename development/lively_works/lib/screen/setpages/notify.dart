import 'package:flutter/material.dart';
import 'package:lively_works/widgets/common.dart';

class Notify extends StatefulWidget {
  const Notify({super.key});

  @override
  State<Notify> createState() => _NotifyState();
}

class _NotifyState extends State<Notify> {
  static const bgColor = Color(0xffF8F9F5);

  bool pushNotification = true;
  bool emailNotification = true;
  bool messageNotification = true;
  bool soundNotification = true;
  bool vibration = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: customAppBar('Notification'),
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
                Icons.notifications_active_outlined,
                color: Color(0xffA6C940),
              ),
              title: const Text("Push Notifications"),
              subtitle: const Text("Receive app notifications"),
              value: pushNotification,
              onChanged: (value) {
                setState(() {
                  pushNotification = value;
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
                Icons.email_outlined,
                color: Color(0xffA6C940),
              ),
              title: const Text("Email Notifications"),
              subtitle: const Text("Receive updates via email"),
              value: emailNotification,
              onChanged: (value) {
                setState(() {
                  emailNotification = value;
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
                Icons.message_outlined,
                color: Color(0xffA6C940),
              ),
              title: const Text("Message Notifications"),
              subtitle: const Text("Receive new message alerts"),
              value: messageNotification,
              onChanged: (value) {
                setState(() {
                  messageNotification = value;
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
                Icons.volume_up_outlined,
                color: Color(0xffA6C940),
              ),
              title: const Text("Notification Sound"),
              subtitle: const Text("Play sound for notifications"),
              value: soundNotification,
              onChanged: (value) {
                setState(() {
                  soundNotification = value;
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
                Icons.vibration_outlined,
                color: Color(0xffA6C940),
              ),
              title: const Text("Vibration"),
              subtitle: const Text("Vibrate on notifications"),
              value: vibration,
              onChanged: (value) {
                setState(() {
                  vibration = value;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}