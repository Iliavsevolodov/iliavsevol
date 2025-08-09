import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

const String tasksBoxName = 'tasksBox';
const String goalsBoxName = 'goalsBox';
const String notesBoxName = 'notesBox';
const String contactsBoxName = 'contactsBox';
const String userBoxName = 'userBox';
const String deletedBoxName = 'deletedBox';

final encryptionKeyProvider = FutureProvider<List<int>>((ref) async {
  const storage = FlutterSecureStorage();
  const keyName = 'hive_key';
  final value = await storage.read(key: keyName);
  if (value == null) {
    throw Exception('Encryption key missing');
  }
  return base64Url.decode(value);
});