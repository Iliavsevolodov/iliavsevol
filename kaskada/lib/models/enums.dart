import 'package:hive/hive.dart';

part 'enums.g.dart';

@HiveType(typeId: 1)
enum TaskPriority {
  @HiveField(0)
  low,
  @HiveField(1)
  medium,
  @HiveField(2)
  high,
}

@HiveType(typeId: 2)
enum TaskCategory {
  @HiveField(0)
  business,
  @HiveField(1)
  personal,
}

@HiveType(typeId: 3)
enum GoalHorizon {
  @HiveField(0)
  month,
  @HiveField(1)
  year,
  @HiveField(2)
  soon,
}

@HiveType(typeId: 4)
enum ContactStatus {
  @HiveField(0)
  touch,
  @HiveField(1)
  thinking,
  @HiveField(2)
  declined,
  @HiveField(3)
  partner,
}

@HiveType(typeId: 5)
enum SubscriptionPlan {
  @HiveField(0)
  free,
  @HiveField(1)
  pro,
}