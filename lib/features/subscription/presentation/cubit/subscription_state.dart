enum SubscriptionStatus { inactive, activating, active, failure }

class SubscriptionState {
  const SubscriptionState({required this.status, this.errorMessage});

  factory SubscriptionState.initial({required bool isSubscriptionActive}) {
    return SubscriptionState(
      status: isSubscriptionActive
          ? SubscriptionStatus.active
          : SubscriptionStatus.inactive,
    );
  }

  final SubscriptionStatus status;
  final String? errorMessage;

  bool get isSubscriptionActive => status == SubscriptionStatus.active;
  bool get isActivating => status == SubscriptionStatus.activating;

  SubscriptionState copyWith({
    SubscriptionStatus? status,
    String? errorMessage,
  }) {
    return SubscriptionState(
      status: status ?? this.status,
      errorMessage: errorMessage,
    );
  }
}
