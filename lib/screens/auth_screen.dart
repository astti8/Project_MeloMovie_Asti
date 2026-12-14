import 'package:material_ui/material_ui.dart';
import '../l10n/strings.dart';
import '../services/app_state.dart';
import 'main_nav.dart';

void _goHome(BuildContext context) => Navigator.pushAndRemoveUntil(
    context, MaterialPageRoute(builder: (_) => const MainNav()), (r) => false);

String? _emailCheck(BuildContext c, String? v) {
  if (v == null || v.trim().isEmpty) return c.tr('required');
  if (!v.contains('@') || !v.contains('.')) return c.tr('bad_email');
  return null;
}

String? _passCheck(BuildContext c, String? v) {
  if (v == null || v.isEmpty) return c.tr('required');
  if (v.length < 6) return c.tr('short_pass');
  return null;
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _pass = TextEditingController();

  void _submit() {
    if (!_form.currentState!.validate()) return;
    final ok = AppState.instance.login(_email.text.trim(), _pass.text);
    if (!ok) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.tr('wrong_login'))));
      return;
    }
    _goHome(context);
  }

  @override
  void dispose() {
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('login'))),
      body: Form(
        key: _form,
        child: ListView(padding: const EdgeInsets.all(24), children: [
          TextFormField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
                labelText: context.tr('email'),
                prefixIcon: const Icon(Icons.email_outlined),
                border: const OutlineInputBorder()),
            validator: (v) => _emailCheck(context, v),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _pass,
            obscureText: true,
            decoration: InputDecoration(
                labelText: context.tr('password'),
                prefixIcon: const Icon(Icons.lock_outline),
                border: const OutlineInputBorder()),
            validator: (v) => _passCheck(context, v),
          ),
          const SizedBox(height: 24),
          FilledButton(
            style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16)),
            onPressed: _submit,
            child: Text(context.tr('login')),
          ),
          TextButton(
            onPressed: () => Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (_) => const RegisterScreen())),
            child: Text(context.tr('no_account')),
          ),
        ]),
      ),
    );
  }
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _pass = TextEditingController();

  void _submit() {
    if (!_form.currentState!.validate()) return;
    final ok = AppState.instance
        .register(_name.text.trim(), _email.text.trim(), _pass.text);
    if (!ok) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.tr('email_used'))));
      return;
    }
    _goHome(context);
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('register'))),
      body: Form(
        key: _form,
        child: ListView(padding: const EdgeInsets.all(24), children: [
          TextFormField(
            controller: _name,
            decoration: InputDecoration(
                labelText: context.tr('name'),
                prefixIcon: const Icon(Icons.person_outline),
                border: const OutlineInputBorder()),
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? context.tr('required') : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
                labelText: context.tr('email'),
                prefixIcon: const Icon(Icons.email_outlined),
                border: const OutlineInputBorder()),
            validator: (v) => _emailCheck(context, v),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _pass,
            obscureText: true,
            decoration: InputDecoration(
                labelText: context.tr('password'),
                prefixIcon: const Icon(Icons.lock_outline),
                border: const OutlineInputBorder()),
            validator: (v) => _passCheck(context, v),
          ),
          const SizedBox(height: 24),
          FilledButton(
            style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16)),
            onPressed: _submit,
            child: Text(context.tr('register')),
          ),
          TextButton(
            onPressed: () => Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (_) => const LoginScreen())),
            child: Text(context.tr('have_account')),
          ),
        ]),
      ),
    );
  }
}
