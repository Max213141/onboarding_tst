import 'package:shared_preferences/shared_preferences.dart';

import '../domain/subscription_plan.dart';
import '../domain/subscription_repository.dart';

class SharedPreferencesSubscriptionRepository
    implements SubscriptionRepository {
  SharedPreferencesSubscriptionRepository(this._preferences);

  static const _subscriptionActiveKey = 'subscription.active';

  final SharedPreferences _preferences;

  static Future<SharedPreferencesSubscriptionRepository> create() async {
    final preferences = await SharedPreferences.getInstance();
    return SharedPreferencesSubscriptionRepository(preferences);
  }

  @override
  Future<bool> isSubscriptionActive() async {
    return _preferences.getBool(_subscriptionActiveKey) ?? false;
  }

  @override
  Future<void> activateSubscription(SubscriptionPlan plan) async {
    final saved = await _preferences.setBool(_subscriptionActiveKey, true);

    if (!saved) {
      throw StateError('Could not save subscription state.');
    }
  }
}
