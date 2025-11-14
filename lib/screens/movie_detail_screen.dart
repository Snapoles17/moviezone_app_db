import 'package:flutter/material.dart';

class MovieDetailScreen extends StatelessWidget {
  final Map<String, dynamic> movie;

  MovieDetailScreen({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(movie['title'])),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Image.network(movie['imageUrl'], height: 200)),
            SizedBox(height: 16),
            Text("🎬 ${movie['title']}", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text("📅 Año: ${movie['year']}"),
            Text("🎥 Director: ${movie['director']}"),
            Text("📁 Género: ${movie['genre']}"),
            SizedBox(height: 12),
            Text("📝 Sinopsis:", style: TextStyle(fontWeight: FontWeight.bold)),
            Text(movie['synopsis']),
          ],
        ),
      ),
    );
  }
}