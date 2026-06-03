import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lively_works/widgets/common.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Images extends StatefulWidget {
  const Images({super.key});

  @override
  State<Images> createState() => _ImagesState();
}

class _ImagesState extends State<Images> {
  List<File> images = [];

  @override
  void initState() {
    super.initState();
    loadImages();
  }

  Future<void> loadImages() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> paths = prefs.getStringList('images') ?? [];

    setState(() {
      images = paths.map((path) => File(path)).toList();
    });
  }

  Future<void> saveImages() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> paths =
        images.map((image) => image.path).toList();

    await prefs.setStringList('images', paths);
  }

  Future<void> pickImage() async {
    final image =
        await ImagePicker().pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        images.add(File(image.path));
      });

      saveImages();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: customAppBar('Images'),

      body: images.isEmpty
          ? const Center(
              child: Text(
                'No Images Added',
                style: TextStyle(fontSize: 18),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: images.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (context, index) {
                return Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.file(
                        images[index],
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                      ),
                    ),

                    Positioned(
                      right: 5,
                      top: 5,
                      child: CircleAvatar(
                        radius: 8,
                        backgroundColor: Colors.red,
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          iconSize: 5,
                          color: Colors.white,
                          icon: const Icon(Icons.close),
                          onPressed: () async {
                            setState(() {
                              images.removeAt(index);
                            });

                            saveImages();
                          },
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xffA6C940),
        onPressed: pickImage,
        child: const Icon(Icons.add),
      ),
    );
  }
}