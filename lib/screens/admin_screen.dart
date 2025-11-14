import 'package:flutter/material.dart';
import '../services/movie_service.dart';

class AdminScreen extends StatefulWidget {
  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final MovieService movieService = MovieService();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController yearController = TextEditingController();
  final TextEditingController directorController = TextEditingController();
  final TextEditingController genreController = TextEditingController();
  final TextEditingController synopsisController = TextEditingController();
  final TextEditingController imageUrlController = TextEditingController();

  void _addMovie() async {
    final data = {
      'title': titleController.text.trim(),
      'year': int.tryParse(yearController.text.trim()) ?? 0,
      'director': directorController.text.trim(),
      'genre': genreController.text.trim(),
      'synopsis': synopsisController.text.trim(),
      'imageUrl': imageUrlController.text.trim(),
    };

    await movieService.addMovie(data);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Película agregada"), backgroundColor: Colors.green),
    );
    _clearFields();
  }

  void _clearFields() {
    titleController.clear();
    yearController.clear();
    directorController.clear();
    genreController.clear();
    synopsisController.clear();
    imageUrlController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Administrar catálogo")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            _buildField("Título", titleController),
            _buildField("Año", yearController),
            _buildField("Director", directorController),
            _buildField("Género", genreController),
            _buildField("Sinopsis", synopsisController),
            _buildField("URL de imagen", imageUrlController),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: _addMovie,
              child: Text("Agregar película"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
      ),
    );
  }
}