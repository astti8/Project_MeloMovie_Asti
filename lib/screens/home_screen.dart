import 'package:material_ui/material_ui.dart';
import '../data/movies.dart';
import '../l10n/strings.dart';
import '../models/movie.dart';
import '../widgets/common.dart';
import 'detail_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _type, _genre, _country;
  final PageController _pc = PageController(viewportFraction: 0.92);

  // 5 film dengan kenaikan rating terbesar bulan ini
  List<Movie> get _trending {
    final l = [...allMovies]
      ..sort((a, b) => b.ratingGain.compareTo(a.ratingGain));
    return l.take(5).toList();
  }

  List<Movie> get _recs => allMovies
      .where((m) =>
          (_type == null || m.type == _type) &&
          (_genre == null || m.genre == _genre) &&
          (_country == null || m.country == _country))
      .toList();

  void _pick(
      List<String> options, String? current, ValueChanged<String?> onSel) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => SafeArea(
        child: ListView(shrinkWrap: true, children: [
          ListTile(
            title: Text(context.tr('all')),
            trailing: current == null ? const Icon(Icons.check) : null,
            onTap: () {
              onSel(null);
              Navigator.pop(ctx);
            },
          ),
          for (final o in options)
            ListTile(
              title: Text(o),
              trailing: current == o ? const Icon(Icons.check) : null,
              onTap: () {
                onSel(o);
                Navigator.pop(ctx);
              },
            ),
        ]),
      ),
    );
  }

  Widget _chip(String label, bool active, VoidCallback onTap) => Padding(
        padding: const EdgeInsets.only(right: 8),
        child: ActionChip(
          label: Text('$label ▾'),
          backgroundColor:
              active ? Theme.of(context).colorScheme.primaryContainer : null,
          onPressed: onTap,
        ),
      );

  @override
  void dispose() {
    _pc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final trend = _trending;
    final list = _recs;
    final genres = allMovies.map((m) => m.genre).toSet().toList();
    final countries = allMovies.map((m) => m.country).toSet().toList();
    final title = Theme.of(context).textTheme.titleLarge;

    return Scaffold(
      appBar: AppBar(
        title: const Text('MeloMovie',
            style: TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: context.tr('search_hint'),
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const SearchScreen())),
          ),
        ],
      ),
      body: CustomScrollView(slivers: [
        // Tombol kecil filter: jenis, genre, negara
        SliverToBoxAdapter(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(children: [
              _chip(_type ?? context.tr('type'), _type != null,
                  () => _pick(['Film', 'Drama'], _type, (v) => setState(() => _type = v))),
              _chip(_genre ?? context.tr('genre'), _genre != null,
                  () => _pick(genres, _genre, (v) => setState(() => _genre = v))),
              _chip(_country ?? context.tr('country'), _country != null,
                  () => _pick(countries, _country, (v) => setState(() => _country = v))),
            ]),
          ),
        ),
        // Banner film naik rating
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Text(context.tr('trending'), style: title),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 200,
            child: PageView.builder(
              controller: _pc,
              itemCount: trend.length,
              itemBuilder: (_, i) => _Banner(trend[i]),
            ),
          ),
        ),
        // Rekomendasi
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
            child: Text(context.tr('recommended'), style: title),
          ),
        ),
        if (list.isEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Center(child: Text(context.tr('not_found'))),
            ),
          ),
        SliverPadding(
          padding: const EdgeInsets.all(12),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (_, i) => MovieCard(list[i]),
              childCount: list.length,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 0.52,
              crossAxisSpacing: 10,
              mainAxisSpacing: 12,
            ),
          ),
        ),
      ]),
    );
  }
}

class _Banner extends StatelessWidget {
  final Movie movie;
  const _Banner(this.movie);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: GestureDetector(
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => DetailScreen(movie: movie))),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Stack(fit: StackFit.expand, children: [
              NetImage(movie.backdrop),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black87],
                  ),
                ),
              ),
              Positioned(
                left: 12,
                right: 12,
                bottom: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(movie.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                    Row(children: [
                      const Icon(Icons.star, size: 16, color: Colors.amber),
                      Text(' ${movie.rating}   '),
                      Text('▲ +${movie.ratingGain}',
                          style: const TextStyle(color: Colors.greenAccent)),
                    ]),
                  ],
                ),
              ),
            ]),
          ),
        ),
      );
}
