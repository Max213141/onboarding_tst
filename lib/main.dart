import 'package:flutter/material.dart';

import 'app/app.dart';
import 'features/subscription/data/shared_preferences_subscription_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final subscriptionRepository =
      await SharedPreferencesSubscriptionRepository.create();
  final isSubscriptionActive = await subscriptionRepository
      .isSubscriptionActive();

  runApp(
    LearningApp(
      initialSubscriptionActive: isSubscriptionActive,
      subscriptionRepository: subscriptionRepository,
    ),
  );
}
