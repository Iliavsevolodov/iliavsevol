import 'package:hive/hive.dart';

part 'note.g.dart';

@HiveType(typeId: 13)
class Note {
  @HiveField(0)
  String id;
  @HiveField(1)
  String text;
  @HiveField(2)
  List<String> tags;
  @HiveField(3)
  bool pinned;
  @HiveField(4)
  DateTime createdAt;
  @HiveField(5)
  DateTime updatedAt;
  @HiveField(6)
  bool isDeleted;
  @HiveField(7)
  DateTime? deletedAt;

  Note({
    required this.id,
    required this.text,
    List<String>? tags,
    this.pinned = false,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.isDeleted = false,
    this.deletedAt,
  })  : tags = tags ?? <String>[],
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();
}