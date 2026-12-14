import 'package:material_ui/material_ui.dart';
import '../data/movies.dart';
import '../l10n/strings.dart';
import '../widgets/common.dart';
import 'detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final q = _q.toLowerCase().trim();
    final results = q.isEmpty
        ? allMovies
        : allMovies
            .where((m) =>
                m.title.toLowerCase().contains(q) ||
                m.cast.toLowerCase().contains(q) ||
                m.genre.toLowerCase().contains(q) ||
                m.country.toLowerCase().contains(q))
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          autofocus: true,
          decoration: InputDecoration(
              hintText: context.tr('search_hint'), border: InputBorder.none),
          onChanged: (v) => setState(() => _q = v),
        ),
      ),
      body: results.isEmpty
          ? Center(child: Text(context.tr('not_found')))
          : ListView.builder(
              itemCount: results.length,
              itemBuilder: (_, i) {
                final m = results[i];
                return ListTile(
                  leading: SizedBox(
                    width: 48,
                    height: 64,
                    child: ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: NetImage(m.poster)),
                  ),
                  title: Text(m.title),
                  subtitle: Text('${m.type} • ${m.genre} • ${m.country}'),
                  trailing: Text('⭐ ${m.rating}'),
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => DetailScreen(movie: m))),
                );
              },
            ),
    );
  }
}
