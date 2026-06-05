import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:lively_works/widgets/common.dart';

class AppModel {
  final int id;
  final String name;
  final String category;
  final String company;
  final int founded;
  final String founder;
  final String monthlyActiveUsers;
  final String image;
  final String description;
  final double rating;
  final String headquarters;

  AppModel({
    required this.id,
    required this.name,
    required this.category,
    required this.company,
    required this.founded,
    required this.founder,
    required this.monthlyActiveUsers,
    required this.image,
    required this.description,
    required this.rating,
    required this.headquarters,
  });

  factory AppModel.fromJson(Map<String, dynamic> json) {
    return AppModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      category: json['category'] ?? '',
      company: json['company'] ?? '',
      founded: json['founded'] ?? 0,
      founder: json['founder'] ?? '',
      monthlyActiveUsers: json['monthly_active_users'] ?? '',
      image: json['image'] ?? '',
      description: json['description'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      headquarters: json['headquarters'] ?? '',
    );
  }
}

class Music {
  final int id;
  final String name;
  final String artist;
  final String album;
  final int year;
  final String image;
  final String description;
  final double rating;

  Music({
    required this.id,
    required this.name,
    required this.artist,
    required this.album,
    required this.year,
    required this.image,
    required this.description,
    required this.rating,
  });

  factory Music.fromJson(Map<String, dynamic> json) {
    return Music(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      artist: json['artist'] ?? '',
      album: json['album'] ?? '',
      year: json['year'] ?? 0,
      image: json['image'] ?? '',
      description: json['description'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'artist': artist,
      'album': album,
      'year': year,
      'image': image,
      'description': description,
      'rating': rating,
    };
  }
}

class Movie {
  final String name;
  final String image;
  final String description;
  final double rating;
  final int year;
  final String director;

  Movie({
    required this.name,
    required this.image,
    required this.description,
    required this.rating,
    required this.year,
    required this.director,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      name: json['name'] ?? '',
      image: json['image'] ?? '',
      description: json['description'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      year: json['year'] ?? 0,
      director: json['director'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'image': image,
      'description': description,
      'rating': rating,
      'year': year,
      'director': director,
    };
  }
}

class Searchpage extends StatefulWidget {
  const Searchpage({super.key});

  @override
  State<Searchpage> createState() => _SearchpageState();
}

class _SearchpageState extends State<Searchpage> {
  TextEditingController searchController = TextEditingController();

  String searchText = "";

  List<Movie> movies = [];
  List<Music> songs = [];
  List<AppModel> apps = [];

  @override
  void initState() {
    super.initState();
    loadApps();
    loadMovies();
    loadSongs();
    product();

  }
Future<void> product() async {
  final response = await http.get(
    Uri.parse('https://dummyjson.com/products'),
    headers: {
      "Accept": "application/json",
    },
  );

  print(response.body);
  final data = jsonDecode(response.body);
  print(data);
}
  Future<void> loadMovies() async {
    String data = await rootBundle.loadString('asset/data/movies.json');

    List<dynamic> jsonResult = jsonDecode(data);

    setState(() {
      movies = jsonResult.map((movie) => Movie.fromJson(movie)).toList();
    });
  }

  Future<void> loadSongs() async {
    String data = await rootBundle.loadString('asset/data/music.json');

    List<dynamic> jsonResult = jsonDecode(data);

    setState(() {
      songs = jsonResult.map((song) => Music.fromJson(song)).toList();
    });
  }

  Future<void> loadApps() async {
    String data = await rootBundle.loadString('asset/data/app.json');

    print(data);

    List<dynamic> jsonResult = jsonDecode(data);

    setState(() {
      apps = jsonResult.map((app) => AppModel.fromJson(app)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredApps = apps.where((app) {
      return app.name.toLowerCase().contains(searchText);
    }).toList();

    final filteredMovies = movies.where((movie) {
      return movie.name.toLowerCase().contains(searchText);
    }).toList();

    final filteredSongs = songs.where((song) {
      return song.name.toLowerCase().contains(searchText) ||
          song.artist.toLowerCase().contains(searchText);
    }).toList();

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: bgColor,
        appBar: customAppBar('Search Page'),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            children: [
              /// Search Bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.white,
                      offset: Offset(-5, -5),
                      blurRadius: 10,
                    ),
                    BoxShadow(
                      color: Color(0xFFD0D3CC),
                      offset: Offset(5, 5),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: TextField(
                  controller: searchController,
                  onChanged: (value) {
                    setState(() {
                      searchText = value.toLowerCase();
                    });
                  },
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    icon: Icon(Icons.search),
                    hintText: "Search...",
                  ),
                ),
              ),

              const SizedBox(height: 10),

              /// Tab Bar
              const TabBar(
                labelColor: Color(0xffA6C940),
                unselectedLabelColor: Colors.grey,
                indicatorColor: Color(0xffA6C940),
                indicatorWeight: 3,
                tabs: [
                  Tab(text: "Apps"),
                  Tab(text: "Movies"),
                  Tab(text: "Music"),
                ],
              ),

              const SizedBox(height: 10),

              /// Tab Views
              Expanded(
                child: TabBarView(
                  children: [
                    /// Apps
                    apps.isEmpty
                        ? const Center(child: CircularProgressIndicator())
                        : ListView.builder(
                            itemCount: filteredApps.length,
                            itemBuilder: (context, index) {
                              final app = filteredApps[index];

                              return appCard(
                                name: app.name,
                                category: app.category,
                                company: app.company,
                                image: app.image,
                                description: app.description,
                                rating: app.rating,
                                founded: app.founded,
                                users: app.monthlyActiveUsers,
                              );
                            },
                          ),

                    /// Movies
                    movies.isEmpty
                        ? const Center(child: CircularProgressIndicator())
                        : ListView.builder(
                            itemCount: filteredMovies.length,
                            itemBuilder: (context, index) {
                              final movie = filteredMovies[index];

                              return movieCard(
                                name: movie.name,
                                image: movie.image,
                                description: movie.description,
                                rating: movie.rating,
                                year: movie.year,
                                director: movie.director,
                              );
                            },
                          ),

                    /// Music
                    songs.isEmpty
                        ? const Center(child: CircularProgressIndicator())
                        : ListView.builder(
                            itemCount: filteredSongs.length,
                            itemBuilder: (context, index) {
                              final song = filteredSongs[index];

                              return musicCard(
                                name: song.name,
                                artist: song.artist,
                                album: song.album,
                                image: song.image,
                                description: song.description,
                                rating: song.rating,
                                year: song.year,
                              );
                            },
                          ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget movieCard({
    required String name,
    required String image,
    required String description,
    required double rating,
    required int year,
    required String director,
  }) {
    return Card(
      color: bgColor,
      margin: const EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                image,
                height: 150,
                width: 100,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 150,
                    width: 100,
                    color: Colors.grey.shade300,
                    child: const Icon(Icons.image_not_supported),
                  );
                },
              ),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    "⭐ $rating",
                    style: const TextStyle(
                      color: Color(0xffA6C940),
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text("Year: $year"),

                  Text("Director: $director"),

                  const SizedBox(height: 8),

                  Text(
                    description,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget musicCard({
    required String name,
    required String artist,
    required String album,
    required String image,
    required String description,
    required double rating,
    required int year,
  }) {
    return Card(
      color: bgColor,
      margin: const EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                image,
                height: 100,
                width: 100,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 100,
                    width: 100,
                    color: Colors.grey.shade300,
                    child: const Icon(Icons.music_note),
                  );
                },
              ),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(artist),

                  Text("Album: $album"),

                  Text("Year: $year"),

                  Text(
                    "⭐ $rating",
                    style: const TextStyle(color: Color(0xffA6C940)),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    description,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget appCard({
    required String name,
    required String category,
    required String company,
    required String image,
    required String description,
    required double rating,
    required int founded,
    required String users,
  }) {
    return Card(
      color: bgColor,
      margin: const EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                image,
                height: 100,
                width: 100,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 100,
                    width: 100,
                    color: Colors.grey.shade300,
                    child: const Icon(Icons.apps),
                  );
                },
              ),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(category, style: const TextStyle(color: Colors.grey)),

                  const SizedBox(height: 5),

                  Text("Company: $company"),
                  Text("Founded: $founded"),
                  Text("Users: $users"),

                  Text(
                    "⭐ $rating",
                    style: const TextStyle(
                      color: Color(0xffA6C940),
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    description,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
