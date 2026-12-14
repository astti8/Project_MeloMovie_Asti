class Movie {
  final int id;
  final String title, type, genre, country;
  final String producer, director, cast, duration, synopsis;
  final String poster, backdrop, videoUrl;
  final int year;
  final double rating;
  final double ratingGain; // kenaikan rating 1 bulan terakhir

  const Movie({
    required this.id,
    required this.title,
    required this.type,
    required this.genre,
    required this.country,
    required this.year,
    required this.rating,
    required this.ratingGain,
    required this.producer,
    required this.director,
    required this.cast,
    required this.duration,
    required this.synopsis,
    required this.poster,
    required this.backdrop,
    required this.videoUrl,
  });
}
