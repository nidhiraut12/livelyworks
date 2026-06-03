import 'package:flutter/material.dart';
import 'package:lively_works/widgets/common.dart';

class Onbording extends StatefulWidget {
  const Onbording({super.key});

  @override
  State<Onbording> createState() => _OnbordingState();
}

class _OnbordingState extends State<Onbording> {
  int currentPage = 0;

  List<String> titles = [
    "Welcome",
    "Explore",
    "Get Started",
  ];

  List<String> descriptions = [
    "Welcome to our application. Manage your tasks and enjoy a seamless experience.",
    "Discover powerful features and tools that help you stay productive every day.",
    "Everything is ready. Start exploring and enjoy all the features of the app.",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: customAppBar('On Boarding'),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            /// Image Placeholder
            Container(
              
              child: Center(
                child: Image.asset('asset/img.png'),
              ),
            ),

            const SizedBox(height: 40),

            Text(
              titles[currentPage],
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              descriptions[currentPage],
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
                height: 1.5,
              ),
            ),

            const Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 10,
                  width: currentPage == index ? 25 : 10,
                  decoration: BoxDecoration(
                    color: currentPage == index
                        ? const Color(0xffA6C940)
                        : Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                currentPage == 0
                    ? const SizedBox()
                    : ElevatedButton(
                        onPressed: () {
                          setState(() {
                            currentPage--;
                          });
                        },
                        child: const Text("Previous"),
                      ),

                ElevatedButton(
                  onPressed: () {
                    if (currentPage < 2) {
                      setState(() {
                        currentPage++;
                      });
                    } else {
                      Navigator.pop(context);
                    }
                  },
                  child: Text(
                    currentPage == 2 ? "Done" : "Next",
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}