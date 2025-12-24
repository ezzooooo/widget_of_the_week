import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

@immutable
class Movie {
  final int id;
  final String? title;
  final String? releaseDate;
  final double? voteAverage;
  final String? overview;

  const Movie({
    required this.id,
    this.title,
    this.releaseDate,
    this.voteAverage,
    this.overview,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'],
      title: json['title'],
      voteAverage: json['vote_average'],
      overview: json['overview'],
      releaseDate: json['release_date'],
    );
  }
}

class MyFutureBuilderWidget extends StatefulWidget {
  const MyFutureBuilderWidget({super.key});

  @override
  State<MyFutureBuilderWidget> createState() => _MyFutureBuilderWidgetState();
}

class _MyFutureBuilderWidgetState extends State<MyFutureBuilderWidget> {
  int movieId = 11;
  Movie? lastMovie;

  Future<Movie> fetchMovie() async {
    final response = await http.get(
      Uri.parse('https://api.themoviedb.org/3/movie/$movieId'),
      headers: {
        'Authorization':
            'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI4MTcwZGM3MzUwOTA2MWEwOTk4OWIzODcwY2VmZjFjNiIsIm5iZiI6MTc2NDgwODEwNC4yOTcsInN1YiI6IjY5MzBkNWE4ZTU3NTM4NjIzZmYyNDQ5NyIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.vNjbeYZeuvFIX-I12P8BZYJL3sxLfE7cUkr2XBlzasg',
      },
    );

    if (response.statusCode == 200) {
      final Movie movie = Movie.fromJson(json.decode(response.body));
      lastMovie = movie;

      return movie;
    } else {
      throw Exception('Failed to load movie: ${response.statusCode}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TMDB Movie')),
      body: FutureBuilder<Movie>(
        future: fetchMovie(),
        initialData: lastMovie,
        builder: (context, snapshot) {
          print('connectionState: ${snapshot.connectionState}');
          print('hasError: ${snapshot.hasError}');
          print('hasData: ${snapshot.hasData}');
          print('data: ${snapshot.data}');
          print('--------------------------------');

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (snapshot.hasData) {
            final Movie movie = snapshot.data!;

            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title ?? 'No title',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Release Date: ${movie.releaseDate ?? 'N/A'}',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Rating: ${movie.voteAverage ?? 'N/A'}',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    movie.overview ?? 'No overview',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            );
          }

          return const Center(child: Text('No data available'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            movieId++;
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
