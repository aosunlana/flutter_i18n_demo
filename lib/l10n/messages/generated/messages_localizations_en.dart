// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'messages_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class MessagesLocalizationsEn extends MessagesLocalizations {
  MessagesLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get title => 'Messages';

  @override
  String get emptyState => 'No messages yet';

  @override
  String get inputHint => 'Type a message...';
}
