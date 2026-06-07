import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter_i18n_demo/main.dart';
import 'package:flutter_i18n_demo/providers/locale_provider.dart';
import 'package:flutter_i18n_demo/l10n/home/generated/home_localizations.dart';
import 'package:flutter_i18n_demo/l10n/messages/generated/messages_localizations.dart';
import 'package:flutter_i18n_demo/l10n/settings/generated/settings_localizations.dart';
import 'package:flutter_i18n_demo/l10n/common/generated/common_localizations.dart';

void main() {
  testWidgets('i18n Demo smoke test - English default', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});

    final localeProvider = LocaleProvider();
    await localeProvider.init();

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: localeProvider,
        child: MaterialApp(
          locale: localeProvider.locale,
          supportedLocales: const [Locale('en'), Locale('id')],
          localizationsDelegates: const [
            HomeLocalizations.delegate,
            MessagesLocalizations.delegate,
            SettingsLocalizations.delegate,
            CommonLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: const MyApp(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Home screen title should be visible
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Welcome to our app'), findsOneWidget);
  });
}
