import 'package:material_ui/material_ui.dart';
import '../l10n/strings.dart';
import '../services/app_state.dart';

// ---------- PROFIL ----------
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final TextEditingController _name =
      TextEditingController(text: AppState.instance.name);
  late final TextEditingController _email =
      TextEditingController(text: AppState.instance.email);

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('profile'))),
      body: ListView(padding: const EdgeInsets.all(24), children: [
        TextField(
          controller: _name,
          decoration: InputDecoration(
              labelText: context.tr('name'),
              border: const OutlineInputBorder()),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _email,
          enabled: false,
          decoration: InputDecoration(
              labelText: context.tr('email'),
              border: const OutlineInputBorder()),
        ),
        const SizedBox(height: 24),
        FilledButton(
          style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16)),
          onPressed: () {
            AppState.instance.updateName(_name.text.trim());
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(context.tr('saved'))));
          },
          child: Text(context.tr('save')),
        ),
      ]),
    );
  }
}

// ---------- ATURAN APLIKASI ----------
class RulesScreen extends StatelessWidget {
  const RulesScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(context.tr('rules'))),
        body: ListView(padding: const EdgeInsets.all(24), children: [
          Text(context.tr('rules_text'), style: const TextStyle(height: 1.7)),
        ]),
      );
}

// ---------- PANDUAN LANSIA & DISABILITAS ----------
class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = AppState.instance;
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('guide'))),
      body: ListenableBuilder(
        listenable: s,
        builder: (context, _) =>
            ListView(padding: const EdgeInsets.all(24), children: [
          Text(context.tr('guide_text'), style: const TextStyle(height: 1.6)),
          const SizedBox(height: 24),
          Text(context.tr('text_size'),
              style: Theme.of(context).textTheme.titleMedium),
          Slider(
            value: s.textScale,
            min: 0.9,
            max: 1.6,
            divisions: 7,
            label: '${(s.textScale * 100).round()}%',
            onChanged: s.setTextScale,
          ),
          SwitchListTile(
            title: Text(context.tr('contrast')),
            value: s.highContrast,
            onChanged: s.setContrast,
          ),
        ]),
      ),
    );
  }
}

// ---------- BAHASA INTERNASIONAL ----------
class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  static const Map<String, String> _langs = {
    'id': 'Bahasa Indonesia',
    'en': 'English',
    'ms': 'Bahasa Melayu',
  };

  @override
  Widget build(BuildContext context) {
    final s = AppState.instance;
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('language'))),
      body: ListenableBuilder(
        listenable: s,
        builder: (context, _) => ListView(children: [
          for (final e in _langs.entries)
            ListTile(
              title: Text(e.value),
              trailing: s.lang == e.key ? const Icon(Icons.check) : null,
              onTap: () => s.setLang(e.key),
            ),
        ]),
      ),
    );
  }
}
