// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get app_title => 'KASKADA';

  @override
  String get tab_tasks => 'Задачи';

  @override
  String get tab_goals => 'Цели';

  @override
  String get tab_notes => 'Заметки';

  @override
  String get tab_crm => 'CRM';

  @override
  String get tab_profile => 'Профиль';

  @override
  String get action_create => 'Создать';

  @override
  String get action_save => 'Сохранить';

  @override
  String get action_cancel => 'Отмена';

  @override
  String get action_delete => 'Удалить';

  @override
  String get action_restore => 'Восстановить';

  @override
  String get action_permanently_delete => 'Удалить навсегда';

  @override
  String get action_pay => 'Оплатить';

  @override
  String get empty_tasks => 'Пока нет задач';

  @override
  String get empty_goals => 'Пока нет целей';

  @override
  String get empty_notes => 'Пока нет заметок';

  @override
  String get empty_contacts => 'Пока нет контактов';

  @override
  String get empty_trash => 'Корзина пуста';

  @override
  String get onboarding_title_1 => 'Расти в MLM с фокусом';

  @override
  String get onboarding_sub_1 =>
      'Задачи, цели, заметки и клиенты — в одном приложении.';

  @override
  String get onboarding_title_2 => 'Быстро и единообразно';

  @override
  String get onboarding_sub_2 => '2–3 клика до действия по единым паттернам.';

  @override
  String get onboarding_title_3 => 'Локально и приватно';

  @override
  String get onboarding_sub_3 => 'Данные только на устройстве, шифрованно.';

  @override
  String get subscription_title => 'Подписка';

  @override
  String get subscription_status_free => 'Free';

  @override
  String get subscription_status_pro => 'Pro';

  @override
  String get subscription_benefits =>
      'Безлимитные задачи и CRM, напоминания и др.';

  @override
  String get subscription_price_ru => '499₽/мес';

  @override
  String get subscription_price_en => '\$9.99/мес';

  @override
  String get subscription_pay_cta => 'Перейти на Pro';

  @override
  String get trash_title => 'Корзина';

  @override
  String ttl_hours_left(Object hours) {
    return 'Осталось $hours ч';
  }
}
