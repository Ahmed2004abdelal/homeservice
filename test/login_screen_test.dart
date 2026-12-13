import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:homeservice/core/routing/app_routing.dart';
import 'package:homeservice/core/routing/routs.dart';

void main() {
  testWidgets('Login screen validates and opens signup', (tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        onGenerateRoute: AppRouting.getRouting,
        initialRoute: Routes.login,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Login with Apple'), findsOneWidget);
    expect(find.text('Login with Google'), findsOneWidget);
    expect(find.text('Enter Mobile Number'), findsOneWidget);
    expect(find.text('Forgot Password ?'), findsOneWidget);
    expect(find.text('Didn’t have an account? '), findsOneWidget);

    final loginButton = find.text('Login');
    await tester.ensureVisible(loginButton);
    await tester.tap(loginButton);
    await tester.pumpAndSettle();

    expect(find.text('Enter your mobile number'), findsOneWidget);
    expect(find.text('Enter your password'), findsOneWidget);

    final signupLink = find.text('Signup');
    await tester.ensureVisible(signupLink);
    await tester.tap(signupLink);
    await tester.pumpAndSettle();

    expect(find.text('Create New Account'), findsOneWidget);
  });
}
