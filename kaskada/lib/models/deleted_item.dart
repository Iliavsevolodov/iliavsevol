import 'package:hive/hive.dart';

part 'deleted_item.g.dart';

@HiveType(typeId: 17)
class DeletedItem {
  @HiveField(0)
  String entityType;
  @HiveField(1)
  String entityId;
  @HiveField(2)
  DateTime deletedAt;
  @HiveField(3)
  int ttlSeconds; // default 86400

  DeletedItem({
    required this.entityType,
    required this.entityId,
    DateTime? deletedAt,
    this.ttlSeconds = 86400,
  }) : deletedAt = deletedAt ?? DateTime.now();

  Duration get timeLeft => deletedAt.add(Duration(seconds: ttlSeconds)).difference(DateTime.now());
  bool get isExpired => timeLeft.isNegative;
}