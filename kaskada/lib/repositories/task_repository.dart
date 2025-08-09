import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/task.dart';
import 'box_keys.dart';

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  return TaskRepository(ref);
});

class TaskRepository {
  TaskRepository(this.ref);
  final Ref ref;
  Box<Task>? _box;

  Future<Box<Task>> _openBox() async {
    if (_box?.isOpen == true) return _box!;
    final key = await ref.read(encryptionKeyProvider.future);
    _box = await Hive.openBox<Task>(
      tasksBoxName,
      encryptionCipher: HiveAesCipher(key),
    );
    return _box!;
  }

  Future<List<Task>> getAll() async {
    final box = await _openBox();
    return box.values.where((t) => !t.isDeleted).toList()
      ..sort((a, b) => (a.dueAt ?? DateTime(2100)).compareTo(b.dueAt ?? DateTime(2100)));
  }

  Future<void> upsert(Task task) async {
    final box = await _openBox();
    await box.put(task.id, task..updatedAt = DateTime.now());
  }

  Future<void> softDelete(String id) async {
    final box = await _openBox();
    final t = box.get(id);
    if (t != null) {
      t.isDeleted = true;
      t.deletedAt = DateTime.now();
      t.updatedAt = DateTime.now();
      await box.put(id, t);
    }
  }

  Future<void> restore(String id) async {
    final box = await _openBox();
    final t = box.get(id);
    if (t != null) {
      t.isDeleted = false;
      t.deletedAt = null;
      t.updatedAt = DateTime.now();
      await box.put(id, t);
    }
  }

  Future<void> removePermanently(String id) async {
    final box = await _openBox();
    await box.delete(id);
  }
}