import 'package:flutter/material.dart';
import 'package:lively_works/widgets/common.dart';

class Privacy extends StatefulWidget {
  const Privacy({super.key});

  @override
  State<Privacy> createState() => _PrivacyState();
}

class _PrivacyState extends State<Privacy> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,

      appBar: customAppBar('Privacy & Security'),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.visibility_outlined,
                color: Color(0xffA6C940),
              ),
              title: const Text('Profile Visibility'),
              subtitle: const Text('Control who can view your profile'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
          ),

          const SizedBox(height: 15),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.security_outlined,
                color: Color(0xffA6C940),
              ),
              title: const Text('Two-Factor Authentication'),
              subtitle: const Text('Manage account security'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
          ),

          const SizedBox(height: 15),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.lock_outline,
                color: Color(0xffA6C940),
              ),
              title: const Text('Password & Login'),
              subtitle: const Text('Change password and login settings'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
          ),

          const SizedBox(height: 15),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.fingerprint,
                color: Color(0xffA6C940),
              ),
              title: const Text('Biometric Authentication'),
              subtitle: const Text('Fingerprint and face unlock'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
          ),

          const SizedBox(height: 15),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.location_on_outlined,
                color: Color(0xffA6C940),
              ),
              title: const Text('Location Permissions'),
              subtitle: const Text('Manage location access'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
          ),

          const SizedBox(height: 15),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.description_outlined,
                color: Color(0xffA6C940),
              ),
              title: const Text('Privacy Policy'),
              subtitle: const Text('Read our privacy policy'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
          ),
        ],
      ),
    );
  }
}