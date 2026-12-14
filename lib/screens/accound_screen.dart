import 'package:material_ui/material_ui.dart';
import '../l10n/strings.dart';
import '../services/app_state.dart';
import 'account_pages.dart';
import 'payment_screens.dart';
import 'welcome_screen.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  void _open(BuildContext c, Widget page) =>
      Navigator.push(c, MaterialPageRoute(builder: (_) => page));

  @override
  Widget build(BuildContext context) {
    final s = AppState.instance;
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('account'))),
      body: ListenableBuilder(
        listenable: s,
        builder: (context, _) => ListView(children: [
          const SizedBox(height: 16),
          Center(
            child: CircleAvatar(
              radius: 40,
              child: Text(
                s.name.isEmpty ? '?' : s.name[0].toUpperCase(),
                style: const TextStyle(fontSize: 32),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
              child:
                  Text(s.name, style: Theme.of(context).textTheme.titleLarge)),
          Center(child: Text(s.email)),
          const SizedBox(height: 8),
          Center(
            child: Chip(
              avatar: Icon(s.subscribed ? Icons.verified : Icons.lock_outline,
                  size: 18),
              label: Text(context.tr(s.subscribed ? 'active' : 'inactive')),
            ),
          ),
          const Divider(),
          ListTile(
              leading: const Icon(Icons.person_outline),
              title: Text(context.tr('profile')),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _open(context, const ProfileScreen())),
          ListTile(
              leading: const Icon(Icons.rule),
              title: Text(context.tr('rules')),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _open(context, const RulesScreen())),
          ListTile(
              leading: const Icon(Icons.payment),
              title: Text(context.tr('subscription')),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _open(context, const SubscriptionScreen())),
          ListTile(
              leading: const Icon(Icons.accessibility_new),
              title: Text(context.tr('guide')),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _open(context, const GuideScreen())),
          ListTile(
              leading: const Icon(Icons.language),
              title: Text(context.tr('language')),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _open(context, const LanguageScreen())),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title: Text(context.tr('logout'),
                style: const TextStyle(color: Colors.redAccent)),
            onTap: () {
              s.logout();
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                  (r) => false);
            },
          ),
        ]),
      ),
    );
  }
}
