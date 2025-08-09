import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../repositories/user_repository.dart';
import '../../services/subscription_service.dart';
import '../../models/enums.dart';
import '../../models/user.dart' as model;

class PayReturnPage extends ConsumerWidget {
  const PayReturnPage({super.key, required this.receipt});
  final String? receipt;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: receipt == null
              ? const Text('No receipt')
              : FutureBuilder(
                  future: _processReceipt(ref, receipt!),
                  builder: (context, snap) {
                    if (snap.connectionState != ConnectionState.done) {
                      return const CircularProgressIndicator();
                    }
                    final ok = snap.data == true;
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(ok ? Icons.check_circle_outline : Icons.error_outline, size: 48),
                        const SizedBox(height: 12),
                        Text(ok ? 'Pro activated' : 'Receipt invalid')
                      ],
                    );
                  },
                ),
        ),
      ),
    );
  }

  Future<bool> _processReceipt(WidgetRef ref, String jwt) async {
    final svc = ref.read(subscriptionServiceProvider);
    final payload = await svc.validateReceiptOffline(jwt);
    if (payload == null) return false;
    // Expect payload to contain: plan, exp (ISO or epoch ms)
    final repo = ref.read(userRepositoryProvider);
    final user = await repo.getOrCreate();
    final plan = payload['plan']?.toString() == 'pro' ? SubscriptionPlan.pro : SubscriptionPlan.free;
    final expiresAtRaw = payload['expiresAt'];
    DateTime? expiresAt;
    if (expiresAtRaw is int) {
      expiresAt = DateTime.fromMillisecondsSinceEpoch(expiresAtRaw);
    } else if (expiresAtRaw is String) {
      expiresAt = DateTime.tryParse(expiresAtRaw);
    }
    final updated = model.User(
      id: user.id,
      name: user.name,
      phone: user.phone,
      locale: user.locale,
      subscription: model.Subscription(plan: plan, expiresAt: expiresAt),
    );
    await repo.update(updated);
    return true;
  }
}