import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/app_colors.dart';
import '../../main/presentation/main_screen.dart';
import '../../subscription/domain/subscription_plan.dart';
import '../../subscription/presentation/cubit/subscription_cubit.dart';
import '../../subscription/presentation/cubit/subscription_state.dart';

class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  var _selectedPlan = SubscriptionPlan.yearly;

  void _activateSubscription() {
    context.read<SubscriptionCubit>().activateSubscription(_selectedPlan);
  }

  void _showMainScreen() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const MainScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return BlocListener<SubscriptionCubit, SubscriptionState>(
      listenWhen: (previous, current) =>
          previous.status != current.status &&
          (current.isSubscriptionActive ||
              current.status == SubscriptionStatus.failure),
      listener: (context, state) {
        if (state.isSubscriptionActive) {
          _showMainScreen();
          return;
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              state.errorMessage ?? 'Subscription could not be activated.',
            ),
          ),
        );
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                decoration: const BoxDecoration(
                  color: AppColors.lime,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(35),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: const Icon(Icons.arrow_back_rounded),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Choose your plan',
                      style: textTheme.headlineSmall?.copyWith(
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Unlock the full name-card practice set and keep your learning flow open.',
                      style: textTheme.bodyLarge?.copyWith(
                        fontSize: 17,
                        fontWeight: FontWeight.w300,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                  children: [
                    _PlanOptionCard(
                      title: 'Month',
                      subtitle: 'Flexible access',
                      price: r'$6.99',
                      period: 'per month',
                      accentColor: AppColors.aqua,
                      isSelected: _selectedPlan == SubscriptionPlan.monthly,
                      onTap: () {
                        setState(() {
                          _selectedPlan = SubscriptionPlan.monthly;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    _PlanOptionCard(
                      title: 'Year',
                      subtitle: 'Best value',
                      price: r'$39.99',
                      period: 'per year',
                      badge: 'Save 52%',
                      accentColor: AppColors.yellow,
                      isSelected: _selectedPlan == SubscriptionPlan.yearly,
                      onTap: () {
                        setState(() {
                          _selectedPlan = SubscriptionPlan.yearly;
                        });
                      },
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                child: BlocBuilder<SubscriptionCubit, SubscriptionState>(
                  buildWhen: (previous, current) =>
                      previous.isActivating != current.isActivating,
                  builder: (context, state) {
                    return FilledButton.icon(
                      onPressed: state.isActivating
                          ? null
                          : _activateSubscription,
                      icon: state.isActivating
                          ? const SizedBox.square(
                              dimension: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.6,
                                strokeCap: StrokeCap.round,
                              ),
                            )
                          : const Icon(Icons.lock_open_rounded),
                      label: Text(
                        state.isActivating ? 'Activating' : 'Continue',
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlanOptionCard extends StatelessWidget {
  const _PlanOptionCard({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.period,
    required this.accentColor,
    required this.isSelected,
    required this.onTap,
    this.badge,
  });

  final String title;
  final String subtitle;
  final String price;
  final String period;
  final String? badge;
  final Color accentColor;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: isSelected ? accentColor : AppColors.softSurface,
          borderRadius: BorderRadius.circular(23),
          border: Border.all(color: AppColors.charcoal, width: 1.2),
        ),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.softSurface,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: accentColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.charcoal, width: 1.1),
                ),
                child: Icon(
                  isSelected
                      ? Icons.check_rounded
                      : Icons.radio_button_unchecked_rounded,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            title,
                            style: textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        if (badge != null) ...[
                          const SizedBox(width: 8),
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.pink,
                                borderRadius: BorderRadius.circular(99),
                              ),
                              child: Text(
                                badge!,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.labelSmall?.copyWith(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: 0,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    price,
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    period,
                    style: textTheme.labelSmall?.copyWith(
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
