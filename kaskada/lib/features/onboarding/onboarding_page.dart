import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final controller = PageController();
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: controller,
                onPageChanged: (i) => setState(() => index = i),
                children: const [
                  _Slide(title: 'Grow your MLM with focus', subtitle: 'Tasks, goals, notes, CRM'),
                  _Slide(title: 'Fast and consistent', subtitle: '2–3 taps to action'),
                  _Slide(title: 'Local and private', subtitle: 'Data stays on device'),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  TextButton(onPressed: () => context.go('/tasks'), child: const Text('Skip')),
                  const Spacer(),
                  FilledButton(
                    onPressed: () {
                      if (index < 2) {
                        controller.nextPage(duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
                      } else {
                        context.go('/tasks');
                      }
                    },
                    child: Text(index < 2 ? 'Next' : 'Start'),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  const _Slide({required this.title, required this.subtitle});
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.displayMedium),
          const SizedBox(height: 12),
          Text(subtitle, style: Theme.of(context).textTheme.bodyLarge),
        ],
      ),
    );
  }
}