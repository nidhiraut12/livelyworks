import 'package:flutter/material.dart';

AppBar customAppBar(String title) {
  return AppBar(
    backgroundColor: const Color.fromARGB(255, 231, 254, 164),
    elevation: 0,
    centerTitle: true,
    title: Text(
      title,
      style: const TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.bold,
        fontSize: 22,
      ),
    ),
    iconTheme: const IconThemeData(
      color: Colors.black,
    ),
  );
}

const bgColor = Color(0xffF8F9F5);

Drawer customDrawer(BuildContext context) {
  return Drawer(
    backgroundColor: bgColor,
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        DrawerHeader(
          decoration: const BoxDecoration(
            color: Color.fromARGB(255, 231, 254, 164),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SizedBox(height: 80,width: 80,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(40),
                  child:Image.asset('asset/livelyworks logo.png'),


                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Lively Works",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        ListTile(
          leading: const Icon(Icons.home),
          title: const Text("Home"),
          onTap: () {
            Navigator.pop(context);
          },
        ),

        ListTile(
          leading: const Icon(Icons.search),
          title: const Text("Search"),
          onTap: () {
            Navigator.pop(context);
          },
        ),

        ListTile(
          leading: const Icon(Icons.settings),
          title: const Text("Settings"),
          onTap: () {
            Navigator.pop(context);
          },
        ),

        ListTile(
          leading: const Icon(Icons.logout),
          title: const Text("Logout"),
          onTap: () {
            Navigator.pop(context);
          },
        ),
      ],
    ),
  );
}