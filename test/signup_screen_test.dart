import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:homeservice/core/routing/app_routing.dart';
import 'package:homeservice/core/routing/routs.dart';

void main() {
  testWidgets('Signup screen validates the empty form', (tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        onGenerateRoute: AppRouting.getRouting,
        initialRoute: Routes.signup,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Create New Account'), findsOneWidget);
    expect(find.text('Enter Name'), findsOneWidget);
    expect(find.text('Already have an account? '), findsOneWidget);

    final signupButton = find.text('Signup');
    await tester.ensureVisible(signupButton);
    await tester.tap(signupButton);
    await tester.pumpAndSettle();

    expect(find.text('Enter your name'), findsOneWidget);
    expect(find.text('Enter your email address'), findsOneWidget);
    expect(find.text('Enter your mobile number'), findsOneWidget);
    expect(find.text('Enter your password'), findsOneWidget);
    expect(find.text('Re-enter your password'), findsOneWidget);
  });
}
