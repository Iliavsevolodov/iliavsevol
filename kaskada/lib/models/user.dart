import 'package:hive/hive.dart';
import 'enums.dart';

part 'user.g.dart';

@HiveType(typeId: 15)
class User {
  @HiveField(0)
  String id;
  @HiveField(1)
  String? name;
  @HiveField(2)
  String? phone;
  @HiveField(3)
  Subscription subscription;
  @HiveField(4)
  String locale; // 'ru' | 'en'

  User({
    required this.id,
    this.name,
    this.phone,
    Subscription? subscription,
    this.locale = 'en',
  }) : subscription = subscription ?? Subscription(plan: SubscriptionPlan.free);
}

@HiveType(typeId: 16)
class Subscription {
  @HiveField(0)
  SubscriptionPlan plan;
  @HiveField(1)
  DateTime? expiresAt;

  Subscription({required this.plan, this.expiresAt});
}