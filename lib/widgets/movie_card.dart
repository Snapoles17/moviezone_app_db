import 'package:flutter/material.dart';

class MovieCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final VoidCallback onTap;

  const MovieCard({super.key, required this.title, required this.imageUrl, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Column(
          children: [
            Image.network(imageUrl, height: 180, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(title, style: const TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}