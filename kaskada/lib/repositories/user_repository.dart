import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';

import '../models/user.dart';
import '../models/enums.dart';
import 'box_keys.dart';

final userRepositoryProvider = Provider<UserRepository>((ref) => UserRepository(ref));

class UserRepository {
  UserRepository(this.ref);
  final Ref ref;
  Box<User>? _box;

  Future<Box<User>> _openBox() async {
    if (_box?.isOpen == true) return _box!;
    final key = await ref.read(encryptionKeyProvider.future);
    _box = await Hive.openBox<User>(
      userBoxName,
      encryptionCipher: HiveAesCipher(key),
    );
    return _box!;
  }

  Future<User> getOrCreate() async {
    final box = await _openBox();
    if (box.isEmpty) {
      final id = const Uuid().v4();
      final user = User(id: id, subscription: Subscription(plan: SubscriptionPlan.free), locale: 'en');
      await box.put('me', user);
      return user;
    }
    return box.get('me')!;
  }

  Future<void> update(User user) async {
    final box = await _openBox();
    await box.put('me', user);
  }
}