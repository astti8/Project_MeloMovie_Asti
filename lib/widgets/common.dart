import 'package:material_ui/material_ui.dart';
import '../models/movie.dart';
import '../screens/detail_screen.dart';

class NetImage extends StatelessWidget {
  final String url;
  const NetImage(this.url, {super.key});

  @override
  Widget build(BuildContext context) => Image.network(
        url,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        loadingBuilder: (c, child, p) =>
            p == null ? child : Container(color: Colors.grey.shade900),
        errorBuilder: (_, _, _) => Container(
          color: Colors.grey.shade800,
          child: const Icon(Icons.movie, size: 40),
        ),
      );
}

class MovieCard extends StatelessWidget {
  final Movie movie;
  const MovieCard(this.movie, {super.key});

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        label: movie.title,
        child: GestureDetector(
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => DetailScreen(movie: movie))),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: NetImage(movie.poster),
                ),
              ),
              const SizedBox(height: 4),
              Text(movie.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              Row(children: [
                const Icon(Icons.star, size: 14, color: Colors.amber),
                const SizedBox(width: 2),
                Text('${movie.rating}', style: const TextStyle(fontSize: 12)),
              ]),
            ],
          ),
        ),
      );
}
