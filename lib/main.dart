import 'package:material_ui/material_ui.dart';
import 'l10n/strings.dart';
import 'screens/welcome_screen.dart';
import 'services/app_state.dart';

const Color kAccent = Color(0xFFFFB020);
const Color kOnAccent = Color(0xFF1A1200);

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final s = AppState.instance;
    return LangScope(
      notifier: s,
      child: ListenableBuilder(
        listenable: s,
        builder: (context, _) {
          final accent = s.highContrast ? const Color(0xFFFFE600) : kAccent;
          final bg = s.highContrast ? Colors.black : const Color(0xFF14111C);
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'MeloMovie',
            theme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.dark,
              colorScheme: ColorScheme.fromSeed(
                seedColor: kAccent,
                brightness: Brightness.dark,
              ).copyWith(primary: accent, onPrimary: kOnAccent),
              scaffoldBackgroundColor: bg,
              appBarTheme: AppBarTheme(
                backgroundColor: bg,
                surfaceTintColor: Colors.transparent,
              ),
              navigationBarTheme: const NavigationBarThemeData(
                backgroundColor: Color(0xFF211C2E),
              ),
              filledButtonTheme: FilledButtonThemeData(
                style: FilledButton.styleFrom(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
            // Menerapkan ukuran teks pilihan pengguna (fitur lansia)
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(s.textScale)),
              child: child!,
            ),
            home: const WelcomeScreen(),
          );
        },
      ),
    );
  }
}
