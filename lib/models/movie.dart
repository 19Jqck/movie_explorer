class Movie {
  final String title;
  final String genre;
  final double rating;
  final String image;
  final String description;
  final int year;
  final String duration;
  final String trailerUrl;

  const Movie({
    required this.title,
    required this.genre,
    required this.rating,
    required this.image,
    required this.description,
    this.year = 2024,
    this.duration = "1h 45m",
    this.trailerUrl = "",
  });
}
