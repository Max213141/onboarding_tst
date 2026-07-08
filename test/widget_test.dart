import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:onboarding_test/app/app.dart';
import 'package:onboarding_test/features/subscription/domain/subscription_plan.dart';
import 'package:onboarding_test/features/subscription/domain/subscription_repository.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('shows onboarding when subscription is inactive', (tester) async {
    await tester.pumpWidget(
      LearningApp(
        initialSubscriptionActive: false,
        subscriptionRepository: _FakeSubscriptionRepository(),
      ),
    );

    expect(find.text('Fast cards, clear progress'), findsOneWidget);
    expect(find.text('English Names'), findsNothing);
  });

  testWidgets('starts on main screen when subscription is active', (
    tester,
  ) async {
    await tester.pumpWidget(
      LearningApp(
        initialSubscriptionActive: true,
        subscriptionRepository: _FakeSubscriptionRepository(isActive: true),
      ),
    );

    expect(find.text('English Names'), findsOneWidget);
    expect(find.text('Olivia'), findsOneWidget);
  });

  testWidgets('continues from paywall and activates subscription', (
    tester,
  ) async {
    final repository = _FakeSubscriptionRepository();

    await tester.pumpWidget(
      LearningApp(
        initialSubscriptionActive: false,
        subscriptionRepository: repository,
      ),
    );

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('View plans'));
    await tester.pumpAndSettle();

    expect(find.text('Choose your plan'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(repository.isActive, isTrue);
    expect(find.text('English Names'), findsOneWidget);
    expect(find.text('Olivia'), findsOneWidget);
  });
}

class _FakeSubscriptionRepository implements SubscriptionRepository {
  _FakeSubscriptionRepository({this.isActive = false});

  bool isActive;

  @override
  Future<void> activateSubscription(SubscriptionPlan plan) async {
    isActive = true;
  }

  @override
  Future<bool> isSubscriptionActive() async {
    return isActive;
  }
}
