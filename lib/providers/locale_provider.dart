import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleProvider extends ChangeNotifier {
  Locale? _locale;

  Locale? get locale => _locale;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final savedCode = prefs.getString('selected_locale');

    if (savedCode != null) {
      _locale = Locale(savedCode);
    } else {
      // Auto-detect on first launch via platform dispatcher
      final deviceLocale =
          WidgetsBinding.instance.platformDispatcher.locale;
      if (deviceLocale.languageCode == 'id') {
        _locale = const Locale('id');
      } else {
        _locale = const Locale('en');
      }
      await prefs.setString('selected_locale', _locale!.languageCode);
    }
    notifyListeners();
  }

  void setLocale(Locale newLocale) async {
    if (_locale == newLocale) return;

    _locale = newLocale;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selected_locale', newLocale.languageCode);
  }
}
