class Movie {
  final String id;
  final String title;
  final double rating;
  final String posterUrl;
  final bool isNowShowing;
  final String genre;
  final String duration;

  const Movie({
    required this.id,
    required this.title,
    required this.rating,
    required this.posterUrl,
    required this.isNowShowing,
    required this.genre,
    required this.duration,
  });
}

const mockMovies = <Movie>[
  Movie(
    id: 'm1',
    title: 'Neon Nights',
    rating: 8.7,
    posterUrl:
        'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?auto=format&fit=crop&w=600&q=80',
    isNowShowing: true,
    genre: 'Sci-Fi',
    duration: '2h 10m',
  ),
  Movie(
    id: 'm2',
    title: 'Last Light',
    rating: 8.1,
    posterUrl:
        'https://images.unsplash.com/photo-1485846234645-a62644f84728?auto=format&fit=crop&w=600&q=80',
    isNowShowing: true,
    genre: 'Action',
    duration: '2h 04m',
  ),
  Movie(
    id: 'm3',
    title: 'Echoes of Time',
    rating: 7.9,
    posterUrl:
        'https://images.unsplash.com/photo-1524985069026-dd778a71c7b4?auto=format&fit=crop&w=600&q=80',
    isNowShowing: true,
    genre: 'Drama',
    duration: '1h 52m',
  ),
  Movie(
    id: 'm4',
    title: 'Aurora Dreams',
    rating: 8.5,
    posterUrl:
        'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?auto=format&fit=crop&w=600&q=80',
    isNowShowing: false,
    genre: 'Fantasy',
    duration: '2h 20m',
  ),
  Movie(
    id: 'm5',
    title: 'Silent Roads',
    rating: 7.6,
    posterUrl:
        'https://images.unsplash.com/photo-1485846234645-a62644f84728?auto=format&fit=crop&w=600&q=80',
    isNowShowing: false,
    genre: 'Adventure',
    duration: '1h 45m',
  ),
];

