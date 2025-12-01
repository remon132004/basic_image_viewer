import 'package:basic_image_viewer/screens/viewer_screen.dart';
import 'package:flutter/material.dart';
import '../widgets/image_item.dart';

class GalleryScreen extends StatelessWidget {
  GalleryScreen({super.key});

  final List<String> imagePathes = [
    'assets/img1.jpg',
    'assets/img2.jpg',
    'assets/img3.jpg',
    'assets/img4.jpg',
    'assets/img5.jpg',
    'assets/img6.jpg',
    'assets/img7.jpg',
    'assets/img8.jpg',
    'assets/img9.jpg',
    'assets/img10.jpg',
    'assets/img11.jpg',
    'assets/img12.jpg',
    'assets/img13.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(title: const Text("Gallery"), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: imagePathes.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            return ImageItem(
              imagePath: imagePathes[index],
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ViewerScreen(images: imagePathes, initialIndex: index),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
