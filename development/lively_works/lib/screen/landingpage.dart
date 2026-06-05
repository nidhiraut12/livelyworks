import 'package:flutter/material.dart';
import 'package:lively_works/screen/pages/homepage.dart';
import 'package:lively_works/screen/pages/profilepage.dart';
import 'package:lively_works/screen/pages/searchpage.dart';

class LandingPage extends StatefulWidget {
  final gender; 
  final username;
  final email;
  final lastName;
  final firstname;
  final image;
  const LandingPage(
    {super.key,
    required this.gender, 
    required this.username, 
    required this.email,
    required  this.lastName, 
    required this.firstname, 
    required this.image});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    const bgColor = Color(0xffF8F9F5);

    final List<Widget> pages = [
      const Homepage(),

     
     Searchpage(),
     Profilepage(
      gender: widget.gender, 
      username: widget.username, 
      lastName: widget.lastName, 
      firstname: widget.firstname, 
      image: widget.image, 
      email: widget.email),

    
    ];

    return Scaffold(
      backgroundColor: bgColor,

      body: pages[currentIndex],

      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(30),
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
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: const Color(0xffA6C940),
          unselectedItemColor: Colors.grey,
          onTap: (value) {
            setState(() {
              currentIndex = value;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: "Search",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}