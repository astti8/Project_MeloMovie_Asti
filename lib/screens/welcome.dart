import 'package:material_ui/material_ui.dart';
import '../l10n/strings.dart';
import 'auth_screens.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(26),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF5B3FBF), Color(0xFF1B1030)],
                  ),
                ),
                child: const Center(
                  child: Icon(Icons.play_arrow_rounded,
                      size: 90, color: Colors.white),
                ),
              ),
              const SizedBox(height: 30),
              const Text('MeloMovie',
                  style: TextStyle(fontSize: 38, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text(context.tr('tagline'),
                  style: const TextStyle(color: Colors.white60, height: 1.4)),
              const SizedBox(height: 28),
              FilledButton(
                style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16)),
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const LoginScreen())),
                child: Text(context.tr('login')),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14))),
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const RegisterScreen())),
                child: Text(context.tr('register')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
