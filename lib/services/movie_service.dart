import 'package:cloud_firestore/cloud_firestore.dart';

class MovieService {
  final CollectionReference movies = FirebaseFirestore.instance.collection('movies');

  Future<void> addMovie(Map<String, dynamic> data) async {
    await movies.add(data);
  }

  Future<void> deleteMovie(String id) async {
    await movies.doc(id).delete();
  }

  Stream<QuerySnapshot> getMovies() {
    return movies.snapshots();
  }

  Future<DocumentSnapshot> getMovieById(String id) async {
    return await movies.doc(id).get();
  }
}