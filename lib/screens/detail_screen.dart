import 'package:material_ui/material_ui.dart';
import '../l10n/strings.dart';
import '../models/movie.dart';
import '../services/app_state.dart';
import '../widgets/common.dart';
import 'payment_screens.dart';
import 'player_screen.dart';

class DetailScreen extends StatelessWidget {
  final Movie movie;
  const DetailScreen({super.key, required this.movie});

  void _play(BuildContext context) {
    if (AppState.instance.subscribed) {
      Navigator.push(context,
          MaterialPageRoute(builder: (_) => PlayerScreen(movie: movie)));
    } else {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(context.tr('need_sub')),
          content: Text(context.tr('need_sub_msg')),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(context.tr('cancel'))),
            FilledButton(
              onPressed: () {
                Navigator.pop(ctx);
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const SubscriptionScreen()));
              },
              child: Text(context.tr('subscribe_now')),
            ),
          ],
        ),
      );
    }
  }

  Widget _row(BuildContext c, String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(
              width: 100,
              child: Text(c.tr(label),
                  style: const TextStyle(color: Colors.white60))),
          Expanded(child: Text(value)),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(
          expandedHeight: 230,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(background: NetImage(movie.backdrop)),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // Profil film: poster + info singkat
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                SizedBox(
                  width: 110,
                  height: 160,
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: NetImage(movie.poster)),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(movie.title,
                            style: Theme.of(context).textTheme.headlineSmall),
                        const SizedBox(height: 8),
                        Wrap(spacing: 6, runSpacing: 6, children: [
                          Chip(label: Text(movie.type)),
                          Chip(label: Text(movie.genre)),
                          Chip(label: Text(movie.country)),
                        ]),
                        Row(children: [
                          const Icon(Icons.star, color: Colors.amber, size: 18),
                          Text(' ${movie.rating}'),
                        ]),
                      ]),
                ),
              ]),
              const SizedBox(height: 16),
              // Tombol putar (terkunci jika belum berlangganan)
              ListenableBuilder(
                listenable: AppState.instance,
                builder: (context, _) => FilledButton.icon(
                  style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16)),
                  onPressed: () => _play(context),
                  icon: Icon(AppState.instance.subscribed
                      ? Icons.play_arrow
                      : Icons.lock),
                  label: Text(context.tr('play')),
                ),
              ),
              const SizedBox(height: 16),
              _row(context, 'producer', movie.producer),
              _row(context, 'director', movie.director),
              _row(context, 'cast', movie.cast),
              _row(context, 'duration', movie.duration),
              _row(context, 'year', '${movie.year}'),
              const SizedBox(height: 16),
              Text(context.tr('synopsis'),
                  style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 6),
              Text(movie.synopsis, style: const TextStyle(height: 1.5)),
            ]),
          ),
        ),
      ]),
    );
  }
}
