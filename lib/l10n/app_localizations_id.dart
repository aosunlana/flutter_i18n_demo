// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Demo i18n';

  @override
  String get welcomeMessage => 'Selamat datang di demo internasionalisasi!';

  @override
  String get loginButton => 'Masuk';

  @override
  String get logoutButton => 'Keluar';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get languageLabel => 'Bahasa';

  @override
  String get selectLanguage => 'Pilih Bahasa';

  @override
  String get currentLanguage => 'Bahasa Saat Ini: Bahasa Indonesia';
}
