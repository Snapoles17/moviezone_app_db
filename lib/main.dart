import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/welcome_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';
import 'screens/admin_screen.dart';
import 'services/movie_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await insertPeliculasDemo(); // Carga inicial de películas
  runApp(MovieZoneApp());
}

class MovieZoneApp extends StatelessWidget {
  const MovieZoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MOVIEZONE',
      debugShowCheckedModeBanner: false,
      initialRoute: '/welcome',
      routes: {
        '/welcome': (context) => WelcomeScreen(),
        '/': (context) => LoginScreen(),
        '/register': (context) => RegisterScreen(),
        '/home': (context) => HomeScreen(),
        '/admin': (context) => AdminScreen(),
      },
    );
  }
}

Future<void> insertPeliculasDemo() async {
  final List<Map<String, dynamic>> peliculas = [gitgit
      {
        "title": "Inception",
        "year": 2010,
        "director": "Christopher Nolan",
        "genre": "Sci-Fi",
        "synopsis": "A thief who enters dreams to steal secrets is offered a chance at redemption.",
        "imageUrl": "https://upload.wikimedia.org/wikipedia/en/7/7f/Inception_ver3.jpg"
      },
      {
        "title": "Parasite",
        "year": 2019,
        "director": "Bong Joon-ho",
        "genre": "Thriller",
        "synopsis": "A poor family schemes to infiltrate a wealthy household, leading to unexpected consequences.",
        "imageUrl": "https://upload.wikimedia.org/wikipedia/en/5/53/Parasite_%282019_film%29.png"
      },
      {
        "title": "The Grand Budapest Hotel",
        "year": 2014,
        "director": "Wes Anderson",
        "genre": "Comedy",
        "synopsis": "A concierge and his protégé become entangled in a murder mystery in a luxurious European hotel.",
        "imageUrl": "https://upload.wikimedia.org/wikipedia/en/a/a6/The_Grand_Budapest_Hotel_Poster.jpg"
      },
      {
        "title": "Interstellar",
        "year": 2014,
        "director": "Christopher Nolan",
        "genre": "Sci-Fi",
        "synopsis": "A team of astronauts travels through a wormhole in search of a new home for humanity.",
        "imageUrl": "https://upload.wikimedia.org/wikipedia/en/b/bc/Interstellar_film_poster.jpg"
      },
      {
        "title": "Coco",
        "year": 2017,
        "director": "Lee Unkrich",
        "genre": "Animation",
        "synopsis": "A young boy journeys to the Land of the Dead to discover his family's musical legacy.",
        "imageUrl": "https://upload.wikimedia.org/wikipedia/en/2/2e/Coco_%282017_film%29_poster.jpg"
      },
      {
        "title": "Roma",
        "year": 2018,
        "director": "Alfonso Cuarón",
        "genre": "Drama",
        "synopsis": "A domestic worker's life unfolds amid political turmoil in 1970s Mexico City.",
        "imageUrl": "https://upload.wikimedia.org/wikipedia/en/b/bf/Roma_%282018_film%29.png"
      },
      {
        "title": "The Social Network",
        "year": 2010,
        "director": "David Fincher",
        "genre": "Drama",
        "synopsis": "The rise of Facebook and the legal battles that followed its creation.",
        "imageUrl": "https://upload.wikimedia.org/wikipedia/en/7/7a/The_Social_Network_film_poster.png"
      },
      {
        "title": "Black Panther",
        "year": 2018,
        "director": "Ryan Coogler",
        "genre": "Action",
        "synopsis": "T'Challa returns to Wakanda to claim the throne and defend his nation from threats.",
        "imageUrl": "https://upload.wikimedia.org/wikipedia/en/0/0c/Black_Panther_film_poster.jpg"
      },
      {
        "title": "Everything Everywhere All at Once",
        "year": 2022,
        "director": "Daniel Kwan & Daniel Scheinert",
        "genre": "Sci-Fi",
        "synopsis": "A woman discovers alternate versions of herself across the multiverse while trying to save reality.",
        "imageUrl": "https://upload.wikimedia.org/wikipedia/en/5/5f/Everything_Everywhere_All_At_Once.jpg"
      },
      {
        "title": "The Shape of Water",
        "year": 2017,
        "director": "Guillermo del Toro",
        "genre": "Fantasy",
        "synopsis": "A mute woman forms a bond with a mysterious aquatic creature in a government lab.",
        "imageUrl": "https://upload.wikimedia.org/wikipedia/en/3/3a/The_Shape_of_Water_%28film%29.png"
      }
  ];

  final movieService = MovieService();
  for (var pelicula in peliculas) {
    await movieService.addMovie(pelicula);
  }
}