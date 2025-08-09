import 'package:hive/hive.dart';
import 'enums.dart';

part 'task.g.dart';

@HiveType(typeId: 10)
class ChecklistItem {
  @HiveField(0)
  String id;
  @HiveField(1)
  String title;
  @HiveField(2)
  bool done;

  ChecklistItem({required this.id, required this.title, this.done = false});
}

@HiveType(typeId: 11)
class Task {
  @HiveField(0)
  String id;
  @HiveField(1)
  String title;
  @HiveField(2)
  String? description;
  @HiveField(3)
  DateTime? dueAt;
  @HiveField(4)
  TaskPriority priority;
  @HiveField(5)
  TaskCategory category;
  @HiveField(6)
  List<ChecklistItem> checklist;
  @HiveField(7)
  String? goalId;
  @HiveField(8)
  bool isDone;
  @HiveField(9)
  DateTime createdAt;
  @HiveField(10)
  DateTime updatedAt;
  @HiveField(11)
  bool isDeleted;
  @HiveField(12)
  DateTime? deletedAt;

  Task({
    required this.id,
    required this.title,
    this.description,
    this.dueAt,
    this.priority = TaskPriority.medium,
    this.category = TaskCategory.business,
    List<ChecklistItem>? checklist,
    this.goalId,
    this.isDone = false,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.isDeleted = false,
    this.deletedAt,
  })  : checklist = checklist ?? <ChecklistItem>[],
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();
}