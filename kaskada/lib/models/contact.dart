import 'package:hive/hive.dart';
import 'enums.dart';

part 'contact.g.dart';

@HiveType(typeId: 14)
class Contact {
  @HiveField(0)
  String id;
  @HiveField(1)
  String name;
  @HiveField(2)
  String phoneE164;
  @HiveField(3)
  ContactStatus status;
  @HiveField(4)
  String? comment;
  @HiveField(5)
  DateTime? nextTouchAt;
  @HiveField(6)
  DateTime createdAt;
  @HiveField(7)
  DateTime updatedAt;
  @HiveField(8)
  bool isDeleted;
  @HiveField(9)
  DateTime? deletedAt;

  Contact({
    required this.id,
    required this.name,
    required this.phoneE164,
    this.status = ContactStatus.touch,
    this.comment,
    this.nextTouchAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.isDeleted = false,
    this.deletedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();
}