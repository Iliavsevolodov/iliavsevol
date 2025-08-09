// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get app_title => 'KASKADA';

  @override
  String get tab_tasks => 'Tasks';

  @override
  String get tab_goals => 'Goals';

  @override
  String get tab_notes => 'Notes';

  @override
  String get tab_crm => 'CRM';

  @override
  String get tab_profile => 'Profile';

  @override
  String get action_create => 'Create';

  @override
  String get action_save => 'Save';

  @override
  String get action_cancel => 'Cancel';

  @override
  String get action_delete => 'Delete';

  @override
  String get action_restore => 'Restore';

  @override
  String get action_permanently_delete => 'Delete permanently';

  @override
  String get action_pay => 'Pay';

  @override
  String get empty_tasks => 'No tasks yet';

  @override
  String get empty_goals => 'No goals yet';

  @override
  String get empty_notes => 'No notes yet';

  @override
  String get empty_contacts => 'No contacts yet';

  @override
  String get empty_trash => 'Trash is empty';

  @override
  String get onboarding_title_1 => 'Grow your MLM with focus';

  @override
  String get onboarding_sub_1 =>
      'Track tasks, goals, notes and clients in one app.';

  @override
  String get onboarding_title_2 => 'Fast and consistent';

  @override
  String get onboarding_sub_2 => '2–3 taps to action with unified patterns.';

  @override
  String get onboarding_title_3 => 'Local and private';

  @override
  String get onboarding_sub_3 => 'Data stays on device, encrypted.';

  @override
  String get subscription_title => 'Subscription';

  @override
  String get subscription_status_free => 'Free';

  @override
  String get subscription_status_pro => 'Pro';

  @override
  String get subscription_benefits =>
      'Unlimited tasks and CRM, reminders and more';

  @override
  String get subscription_price_ru => '499₽/month';

  @override
  String get subscription_price_en => '\$9.99/month';

  @override
  String get subscription_pay_cta => 'Upgrade to Pro';

  @override
  String get trash_title => 'Trash';

  @override
  String ttl_hours_left(Object hours) {
    return '${hours}h left';
  }
}
