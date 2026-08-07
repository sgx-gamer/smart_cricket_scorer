import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smart_cricket_scorer/shared/widgets/buttons/primary_button.dart';
import 'package:smart_cricket_scorer/shared/widgets/empty_states/empty_state_widget.dart';
import 'package:smart_cricket_scorer/core/theme/app_theme.dart';

void main() {
  testWidgets('PrimaryButton renders label and responds to tap',
      (tester) async {
    var tapped = false;

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: PrimaryButton(
              label: 'Continue',
              onPressed: () => tapped = true,
            ),
          ),
        ),
      ),
    );

    expect(find.text('Continue'), findsOneWidget);
    await tester.tap(find.byType(PrimaryButton));
    await tester.pump();
    expect(tapped, isTrue);
  });

  testWidgets('EmptyStateWidget renders title and optional action',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const Scaffold(
          body: EmptyStateWidget(
            title: 'No Teams Available',
            subtitle: 'Create your first team to get started.',
          ),
        ),
      ),
    );

    expect(find.text('No Teams Available'), findsOneWidget);
    expect(find.text('Create your first team to get started.'), findsOneWidget);
  });
}
