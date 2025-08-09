import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../repositories/user_repository.dart';
import '../../services/subscription_service.dart';

class SubscriptionPage extends ConsumerWidget {
  const SubscriptionPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder(
      future: ref.read(userRepositoryProvider).getOrCreate(),
      builder: (context, snapshot) {
        final user = snapshot.data;
        final plan = user?.subscription.plan.name.toUpperCase() ?? 'FREE';
        final expires = user?.subscription.expiresAt != null
            ? ' · Expires ${user!.subscription.expiresAt}'
            : '';
        return Scaffold(
          appBar: AppBar(title: const Text('Subscription')),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Status: $plan$expires', style: Theme.of(context).textTheme.bodyLarge),
                const SizedBox(height: 8),
                const Text('RU: 499₽/мес  ·  EN: \$9.99/month'),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: user == null
                        ? null
                        : () async {
                            final svc = ref.read(subscriptionServiceProvider);
                            final url = svc.buildCheckoutUrl(
                              userId: user.id,
                              plan: 'pro',
                              locale: user.locale,
                            );
                            await launchUrl(url, mode: LaunchMode.externalApplication);
                          },
                    child: const Text('Upgrade to Pro'),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}