import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: 280,
              width: double.infinity,
              child: Image.asset('assets/movie_background.jpg', fit: BoxFit.cover),
            ),
            SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/film_icon.png', width: 50, color: Colors.redAccent),
                SizedBox(width: 12),
                Text("MOVIEZONE", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(height: 40),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  minimumSize: Size(double.infinity, 48),
                ),
                onPressed: () => Navigator.pushNamed(context, '/'),
                child: Text("Comencemos"),
              ),
            ),
            SizedBox(height: 20),
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/register'),
              child: Text(
                "¿Aún no tienes cuenta?\nRegístrate aquí.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w500),
              ),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}