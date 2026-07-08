import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/subscription_plan.dart';
import '../../domain/subscription_repository.dart';
import 'subscription_state.dart';

class SubscriptionCubit extends Cubit<SubscriptionState> {
  SubscriptionCubit({
    required bool initialSubscriptionActive,
    required SubscriptionRepository subscriptionRepository,
  }) : _subscriptionRepository = subscriptionRepository,
       super(
         SubscriptionState.initial(
           isSubscriptionActive: initialSubscriptionActive,
         ),
       );

  final SubscriptionRepository _subscriptionRepository;

  Future<void> activateSubscription(SubscriptionPlan plan) async {
    if (state.isActivating || state.isSubscriptionActive) {
      return;
    }

    emit(const SubscriptionState(status: SubscriptionStatus.activating));

    try {
      await _subscriptionRepository.activateSubscription(plan);
      emit(const SubscriptionState(status: SubscriptionStatus.active));
    } on Object {
      emit(
        const SubscriptionState(
          status: SubscriptionStatus.failure,
          errorMessage: 'Subscription could not be activated.',
        ),
      );
    }
  }
}
