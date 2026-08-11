import 'package:flutter/material.dart';
import '../widgets/featured_movie.dart';
import '../widgets/movie_row.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  // Mock Data
  final String _featuredMovieUrl = 'https://picsum.photos/seed/strangerthings/800/1200';
  final List<String> _trendingUrls = List.generate(10, (index) => 'https://picsum.photos/seed/trend$index/400/600');
  final List<String> _originalsUrls = List.generate(10, (index) => 'https://picsum.photos/seed/orig$index/600/900');
  final List<String> _watchAgainUrls = List.generate(10, (index) => 'https://picsum.photos/seed/watch$index/400/600');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Image.asset('images/netflix_logo.png'), // Or 'assets/images/netflix_logo.png'
        actions: [
          IconButton(
            icon: const Icon(Icons.cast, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.person, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            FeaturedMovie(imageUrl: _featuredMovieUrl),
            MovieRow(title: 'Trending Now', imageUrls: _trendingUrls),
            MovieRow(
              title: 'Netflix Originals',
              imageUrls: _originalsUrls,
              isOriginals: true, // Makes posters taller
            ),
            MovieRow(title: 'Watch It Again', imageUrls: _watchAgainUrls),
            const SizedBox(height: 20), // Padding at the bottom
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.videogame_asset),
            label: 'Games',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.play_circle_outline),
            label: 'New & Hot',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.download_for_offline_outlined),
            label: 'Downloads',
          ),
        ],
      ),
    );
  }
}
