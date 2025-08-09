import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ru'),
  ];

  /// No description provided for @app_title.
  ///
  /// In en, this message translates to:
  /// **'KASKADA'**
  String get app_title;

  /// No description provided for @tab_tasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get tab_tasks;

  /// No description provided for @tab_goals.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get tab_goals;

  /// No description provided for @tab_notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get tab_notes;

  /// No description provided for @tab_crm.
  ///
  /// In en, this message translates to:
  /// **'CRM'**
  String get tab_crm;

  /// No description provided for @tab_profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get tab_profile;

  /// No description provided for @action_create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get action_create;

  /// No description provided for @action_save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get action_save;

  /// No description provided for @action_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get action_cancel;

  /// No description provided for @action_delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get action_delete;

  /// No description provided for @action_restore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get action_restore;

  /// No description provided for @action_permanently_delete.
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get action_permanently_delete;

  /// No description provided for @action_pay.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get action_pay;

  /// No description provided for @empty_tasks.
  ///
  /// In en, this message translates to:
  /// **'No tasks yet'**
  String get empty_tasks;

  /// No description provided for @empty_goals.
  ///
  /// In en, this message translates to:
  /// **'No goals yet'**
  String get empty_goals;

  /// No description provided for @empty_notes.
  ///
  /// In en, this message translates to:
  /// **'No notes yet'**
  String get empty_notes;

  /// No description provided for @empty_contacts.
  ///
  /// In en, this message translates to:
  /// **'No contacts yet'**
  String get empty_contacts;

  /// No description provided for @empty_trash.
  ///
  /// In en, this message translates to:
  /// **'Trash is empty'**
  String get empty_trash;

  /// No description provided for @onboarding_title_1.
  ///
  /// In en, this message translates to:
  /// **'Grow your MLM with focus'**
  String get onboarding_title_1;

  /// No description provided for @onboarding_sub_1.
  ///
  /// In en, this message translates to:
  /// **'Track tasks, goals, notes and clients in one app.'**
  String get onboarding_sub_1;

  /// No description provided for @onboarding_title_2.
  ///
  /// In en, this message translates to:
  /// **'Fast and consistent'**
  String get onboarding_title_2;

  /// No description provided for @onboarding_sub_2.
  ///
  /// In en, this message translates to:
  /// **'2–3 taps to action with unified patterns.'**
  String get onboarding_sub_2;

  /// No description provided for @onboarding_title_3.
  ///
  /// In en, this message translates to:
  /// **'Local and private'**
  String get onboarding_title_3;

  /// No description provided for @onboarding_sub_3.
  ///
  /// In en, this message translates to:
  /// **'Data stays on device, encrypted.'**
  String get onboarding_sub_3;

  /// No description provided for @subscription_title.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get subscription_title;

  /// No description provided for @subscription_status_free.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get subscription_status_free;

  /// No description provided for @subscription_status_pro.
  ///
  /// In en, this message translates to:
  /// **'Pro'**
  String get subscription_status_pro;

  /// No description provided for @subscription_benefits.
  ///
  /// In en, this message translates to:
  /// **'Unlimited tasks and CRM, reminders and more'**
  String get subscription_benefits;

  /// No description provided for @subscription_price_ru.
  ///
  /// In en, this message translates to:
  /// **'499₽/month'**
  String get subscription_price_ru;

  /// No description provided for @subscription_price_en.
  ///
  /// In en, this message translates to:
  /// **'\$9.99/month'**
  String get subscription_price_en;

  /// No description provided for @subscription_pay_cta.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Pro'**
  String get subscription_pay_cta;

  /// No description provided for @trash_title.
  ///
  /// In en, this message translates to:
  /// **'Trash'**
  String get trash_title;

  /// No description provided for @ttl_hours_left.
  ///
  /// In en, this message translates to:
  /// **'{hours}h left'**
  String ttl_hours_left(Object hours);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
