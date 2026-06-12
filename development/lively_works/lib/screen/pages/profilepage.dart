import 'package:flutter/material.dart';
import 'package:lively_works/loginpage.dart';
import 'package:lively_works/widgets/common.dart';

class Profilepage extends StatefulWidget {
  final String gender;
  final String username;
  final String lastName;
  final String firstname;
  final String image;
  final String email;

  const Profilepage({
    super.key,
    required this.gender,
    required this.username,
    required this.lastName,
    required this.firstname,
    required this.image,
    required this.email,
  });

  @override
  State<Profilepage> createState() => _ProfilepageState();
}

class _ProfilepageState extends State<Profilepage> {
  Widget profileTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xffA6C940)),
      title: Text(title),
      subtitle: Text(subtitle),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,

      drawer: customDrawer(context),
      appBar: customAppBar('Profile'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Profile Image
            Container(
              height: 130,
              width: 130,
              decoration: BoxDecoration(
                color: bgColor,
                shape: BoxShape.circle,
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
              child: ClipOval(
                child: widget.image.isNotEmpty
                    ? Image.network(
                        widget.image,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(
                              Icons.person,
                              size: 60,
                              color: Color(0xffA6C940),
                            ),
                      )
                    : const Icon(
                        Icons.person,
                        size: 60,
                        color: Color(0xffA6C940),
                      ),
              ),
            ),

            const SizedBox(height: 20),

            // Name
            Text(
              "${widget.firstname} ${widget.lastName}".trim(),
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 5),

            Text(
              "@${widget.username.isEmpty ? 'user' : widget.username}",
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 30),

            // Profile Details
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(25),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.white,
                    offset: Offset(-5, -5),
                    blurRadius: 10,
                  ),
                  BoxShadow(
                    color: Color(0xFFD0D3CC),
                    offset: Offset(5, 5),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                children: [
                  profileTile(
                    icon: Icons.email,
                    title: "Email",
                    subtitle: widget.email.isEmpty ? "No email" : widget.email,
                  ),
                  const Divider(),
                  profileTile(
                    icon: Icons.person_outline,
                    title: "Gender",
                    subtitle: widget.gender.isEmpty
                        ? "Not specified"
                        : widget.gender.toUpperCase(),
                  ),
                  const Divider(),
                  profileTile(
                    icon: Icons.phone,
                    title: "Phone",
                    subtitle:
                        "+91 9876543210", // You can add this from API later
                  ),
                  const Divider(),
                  profileTile(
                    icon: Icons.location_on,
                    title: "Location",
                    subtitle: "Nagpur, Maharashtra",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Menu Options (keep as is or customize)
            // ... your existing menu
            const SizedBox(height: 30),

            // Logout
            InkWell(
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
              },
              child: Container(
                width: double.infinity,
                height: 55,
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.white,
                      offset: Offset(-5, -5),
                      blurRadius: 10,
                    ),
                    BoxShadow(
                      color: Color(0xFFD0D3CC),
                      offset: Offset(5, 5),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: const Center(
                  child: Text(
                    "Logout",
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
