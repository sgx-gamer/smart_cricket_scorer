import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smart_cricket_scorer/main.dart';

void main() {
  testWidgets('App boots to splash screen without crashing', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: SmartCricketScorerApp()),
    );

    // First frame should be the splash screen (cricket icon + app name).
    await tester.pump();
    expect(find.text('Smart Cricket Scorer'), findsOneWidget);

    // NOTE: This test does not pump past the splash's init future
    // because Firebase is not configured in the test environment yet
    // (see core/config/firebase_options.dart). Once Phase 1 adds a
    // fake/mock auth provider, this test should be extended to pump
    // until settled and assert navigation to /dashboard or /login.
  });
}
