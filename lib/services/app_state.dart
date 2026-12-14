import 'package:material_ui/material_ui.dart';

class AppState extends ChangeNotifier {
  AppState._();
  static final AppState instance = AppState._();

  final Map<String, Map<String, String>> _users = {};

  String name = '';
  String email = '';
  bool subscribed = false;
  String plan = '';
  String lang = 'id'; // id / en / ms
  double textScale = 1.0;
  bool highContrast = false;

  bool register(String n, String e, String p) {
    if (_users.containsKey(e)) return false;
    _users[e] = {'name': n, 'pass': p};
    name = n;
    email = e;
    notifyListeners();
    return true;
  }

  bool login(String e, String p) {
    final u = _users[e];
    if (u == null || u['pass'] != p) return false;
    name = u['name']!;
    email = e;
    notifyListeners();
    return true;
  }

  void logout() {
    name = '';
    email = '';
    subscribed = false;
    plan = '';
    notifyListeners();
  }

  void updateName(String n) {
    name = n;
    if (_users.containsKey(email)) _users[email]!['name'] = n;
    notifyListeners();
  }

  void activate(String p) {
    subscribed = true;
    plan = p;
    notifyListeners();
  }

  void setLang(String l) {
    lang = l;
    notifyListeners();
  }

  void setTextScale(double v) {
    textScale = v;
    notifyListeners();
  }

  void setContrast(bool v) {
    highContrast = v;
    notifyListeners();
  }
}
