// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'GoldKu';

  @override
  String get investmentValue => 'Current Investment Value';

  @override
  String get totalGold => 'Total Gold';

  @override
  String get profit => 'Profit/Loss';

  @override
  String get avgBuyPrice => 'Avg Buy Price';

  @override
  String get portfolioPerformance => 'Portfolio Value Performance';

  @override
  String get recentActivity => 'Recent Activity';

  @override
  String get viewAll => 'View All';

  @override
  String get buyGold => 'Buy Gold';

  @override
  String get sellGold => 'Sell Gold';
}
