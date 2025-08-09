import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/tasks/tasks_page.dart';
import '../features/goals/goals_page.dart';
import '../features/notes/notes_page.dart';
import '../features/crm/crm_page.dart';
import '../features/profile/profile_page.dart';
import '../features/subscription/subscription_page.dart';
import '../features/trash/trash_page.dart';
import '../features/onboarding/onboarding_page.dart';
import '../features/pay/pay_return_page.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  AppRouter._();

  static GoRouter create() {
    return GoRouter(
      navigatorKey: _rootNavigatorKey,
      initialLocation: '/tasks',
      routes: [
        ShellRoute(
          builder: (context, state, child) {
            return _ShellScaffold(child: child);
          },
          routes: [
            GoRoute(
              path: '/tasks',
              pageBuilder: (context, state) => const NoTransitionPage(child: TasksPage()),
            ),
            GoRoute(
              path: '/goals',
              pageBuilder: (context, state) => const NoTransitionPage(child: GoalsPage()),
            ),
            GoRoute(
              path: '/notes',
              pageBuilder: (context, state) => const NoTransitionPage(child: NotesPage()),
            ),
            GoRoute(
              path: '/crm',
              pageBuilder: (context, state) => const NoTransitionPage(child: CrmPage()),
            ),
            GoRoute(
              path: '/profile',
              pageBuilder: (context, state) => const NoTransitionPage(child: ProfilePage()),
            ),
          ],
        ),
        GoRoute(
          path: '/onboarding',
          builder: (context, state) => const OnboardingPage(),
        ),
        GoRoute(
          path: '/subscription',
          builder: (context, state) => const SubscriptionPage(),
        ),
        GoRoute(
          path: '/trash',
          builder: (context, state) => const TrashPage(),
        ),
        GoRoute(
          path: '/pay/return',
          builder: (context, state) {
            final receipt = state.uri.queryParameters['receipt'];
            return PayReturnPage(receipt: receipt);
          },
        ),
      ],
    );
  }
}

class _ShellScaffold extends StatefulWidget {
  const _ShellScaffold({required this.child});
  final Widget child;

  @override
  State<_ShellScaffold> createState() => _ShellScaffoldState();
}

class _ShellScaffoldState extends State<_ShellScaffold> {
  int _index = 0;
  final List<String> _locations = ['/tasks', '/goals', '/notes', '/crm', '/profile'];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final location = GoRouterState.of(context).uri.toString();
    final i = _locations.indexWhere((l) => location.startsWith(l));
    if (i != -1 && i != _index) {
      _index = i;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) {
          setState(() => _index = i);
          context.go(_locations[i]);
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.check_circle_outline), label: 'Tasks'),
          NavigationDestination(icon: Icon(Icons.flag_outlined), label: 'Goals'),
          NavigationDestination(icon: Icon(Icons.note_outlined), label: 'Notes'),
          NavigationDestination(icon: Icon(Icons.people_alt_outlined), label: 'CRM'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            showDragHandle: true,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            builder: (context) => _CreateMenu(onSelect: (route) => context.push(route)),
          );
        },
        label: const Text('+'),
      ),
    );
  }
}

class _CreateMenu extends StatelessWidget {
  const _CreateMenu({required this.onSelect});
  final void Function(String route) onSelect;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.check_circle_outline),
            title: const Text('Create Task'),
            onTap: () => Navigator.of(context).pop(),
          ),
          ListTile(
            leading: const Icon(Icons.flag_outlined),
            title: const Text('Create Goal'),
            onTap: () => Navigator.of(context).pop(),
          ),
          ListTile(
            leading: const Icon(Icons.note_outlined),
            title: const Text('Create Note'),
            onTap: () => Navigator.of(context).pop(),
          ),
          ListTile(
            leading: const Icon(Icons.person_add_alt_1_outlined),
            title: const Text('Create Contact'),
            onTap: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}