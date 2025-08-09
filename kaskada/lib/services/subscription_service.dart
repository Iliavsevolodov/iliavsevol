import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jose/jose.dart';

final subscriptionServiceProvider = Provider<SubscriptionService>((ref) => SubscriptionService());

class SubscriptionService {
  Uri buildCheckoutUrl({required String userId, required String plan, required String locale}) {
    final returnUrl = Uri.parse('kaskada://pay/return');
    final uri = Uri.parse('https://pay.kaskada.app/checkout').replace(queryParameters: {
      'userId': userId,
      'plan': plan,
      'locale': locale,
      'return': returnUrl.toString(),
    });
    return uri;
  }

  Future<Map<String, dynamic>?> validateReceiptOffline(String jwt, {JsonWebKeyStore? jwks}) async {
    try {
      final jws = JsonWebSignature.fromCompactSerialization(jwt);
      final keyStore = jwks ?? JsonWebKeyStore();
      // TODO: Load JWKS from local bundled file or cached from provider when available
      final verified = await jws.verify(keyStore);
      if (!verified) return null;
      final payloadString = jws.unverifiedPayload.stringContent;
      final payload = jsonDecode(payloadString);
      if (payload is Map<String, dynamic>) return payload;
      return null;
    } catch (_) {
      return null;
    }
  }
}