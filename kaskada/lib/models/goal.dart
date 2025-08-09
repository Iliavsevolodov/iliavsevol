import 'package:hive/hive.dart';
import 'enums.dart';

part 'goal.g.dart';

@HiveType(typeId: 12)
class Goal {
  @HiveField(0)
  String id;
  @HiveField(1)
  String title;
  @HiveField(2)
  GoalHorizon horizon;
  @HiveField(3)
  DateTime? deadline;
  @HiveField(4)
  double progress; // 0..1
  @HiveField(5)
  String? comments;
  @HiveField(6)
  List<String> linkedTaskIds;
  @HiveField(7)
  DateTime createdAt;
  @HiveField(8)
  DateTime updatedAt;
  @HiveField(9)
  bool isDeleted;
  @HiveField(10)
  DateTime? deletedAt;

  Goal({
    required this.id,
    required this.title,
    this.horizon = GoalHorizon.month,
    this.deadline,
    this.progress = 0,
    this.comments,
    List<String>? linkedTaskIds,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.isDeleted = false,
    this.deletedAt,
  })  : linkedTaskIds = linkedTaskIds ?? <String>[],
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();
}