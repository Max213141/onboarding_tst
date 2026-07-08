import 'subscription_plan.dart';

abstract interface class SubscriptionRepository {
  Future<bool> isSubscriptionActive();

  Future<void> activateSubscription(SubscriptionPlan plan);
}
