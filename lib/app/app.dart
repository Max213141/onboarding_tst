import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/theme/app_theme.dart';
import '../features/main/presentation/main_screen.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/subscription/domain/subscription_repository.dart';
import '../features/subscription/presentation/cubit/subscription_cubit.dart';
import '../features/subscription/presentation/cubit/subscription_state.dart';

class LearningApp extends StatelessWidget {
  const LearningApp({
    required this.initialSubscriptionActive,
    required this.subscriptionRepository,
    super.key,
  });

  final bool initialSubscriptionActive;
  final SubscriptionRepository subscriptionRepository;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SubscriptionCubit(
        initialSubscriptionActive: initialSubscriptionActive,
        subscriptionRepository: subscriptionRepository,
      ),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Name Cards',
        theme: AppTheme.light(),
        home: const _StartupGate(),
      ),
    );
  }
}

class _StartupGate extends StatelessWidget {
  const _StartupGate();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SubscriptionCubit, SubscriptionState>(
      buildWhen: (previous, current) =>
          previous.isSubscriptionActive != current.isSubscriptionActive,
      builder: (context, state) {
        if (state.isSubscriptionActive) {
          return const MainScreen();
        }

        return const OnboardingScreen();
      },
    );
  }
}
