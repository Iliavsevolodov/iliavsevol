import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path_provider/path_provider.dart';

import 'router/app_router.dart';
import 'theme/app_theme.dart';

// Generated localizations
import 'l10n/generated/app_localizations.dart';

// Models
import 'models/enums.dart';
import 'models/task.dart';
import 'models/goal.dart';
import 'models/note.dart';
import 'models/contact.dart';
import 'models/user.dart';
import 'models/deleted_item.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await _initHiveWithEncryption();

  runApp(const ProviderScope(child: KaskadaApp()));
}

Future<void> _initHiveWithEncryption() async {
  final dir = await getApplicationDocumentsDirectory();
  await Hive.initFlutter(dir.path);

  // Register adapters
  Hive
    ..registerAdapter(TaskPriorityAdapter())
    ..registerAdapter(TaskCategoryAdapter())
    ..registerAdapter(GoalHorizonAdapter())
    ..registerAdapter(ContactStatusAdapter())
    ..registerAdapter(SubscriptionPlanAdapter())
    ..registerAdapter(ChecklistItemAdapter())
    ..registerAdapter(TaskAdapter())
    ..registerAdapter(GoalAdapter())
    ..registerAdapter(NoteAdapter())
    ..registerAdapter(ContactAdapter())
    ..registerAdapter(UserAdapter())
    ..registerAdapter(SubscriptionAdapter())
    ..registerAdapter(DeletedItemAdapter());

  const storage = FlutterSecureStorage();
  const keyName = 'hive_key';
  final existingKey = await storage.read(key: keyName);
  if (existingKey == null) {
    final key = Hive.generateSecureKey();
    await storage.write(key: keyName, value: base64UrlEncode(key));
  }
}

class KaskadaApp extends ConsumerWidget {
  const KaskadaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = AppRouter.create();

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'KASKADA',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      routerConfig: router,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('ru'),
      ],
    );
  }
}
