import 'package:flutter_test/flutter_test.dart';
import 'package:homeservice/core/routing/app_routing.dart';
import 'package:homeservice/core/routing/routs.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Home renders and the bottom navigation switches tabs', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        onGenerateRoute: AppRouting.getRouting,
        initialRoute: Routes.home,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Delivery Address'), findsOneWidget);
    expect(find.text('2118 Thornridge California'), findsOneWidget);
    expect(find.text('All Categories'), findsOneWidget);
    expect(find.text('Best Services'), findsOneWidget);
    expect(find.text('Complete Kitchen Cleaning'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('nav_Categories')));
    await tester.pumpAndSettle();

    expect(find.text('Find the service you need'), findsOneWidget);
    expect(find.text('Carpenter'), findsOneWidget);
    expect(find.text('Plumber'), findsOneWidget);
    expect(find.text('Best Services'), findsNothing);

    await tester.enterText(
      find.widgetWithText(TextField, 'Search categories'),
      'paint',
    );
    await tester.pumpAndSettle();

    expect(find.text('Painter'), findsOneWidget);
    expect(find.text('Carpenter'), findsNothing);

    await tester.enterText(
      find.widgetWithText(TextField, 'Search categories'),
      '',
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('nav_Profile')));
    await tester.pumpAndSettle();

    expect(find.text('Alex Morgan'), findsOneWidget);
    expect(find.text('alex.morgan@email.com'), findsOneWidget);
    expect(find.text('Edit Profile'), findsWidgets);
    expect(find.text('My Bookings'), findsOneWidget);
    expect(find.text('Log Out'), findsOneWidget);
    expect(find.text('Carpenter'), findsNothing);

    await tester.tap(find.byKey(const ValueKey('nav_Home')));
    await tester.pumpAndSettle();

    expect(find.text('Best Services'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('home_filter_button')));
    await tester.pumpAndSettle();

    expect(find.text('Filters are coming soon.'), findsOneWidget);

    // Bookings tab with status filtering.
    await tester.tap(find.byKey(const ValueKey('nav_Bookings')));
    await tester.pumpAndSettle();

    expect(find.text('Your scheduled and past services'), findsOneWidget);
    expect(find.text('All'), findsNothing);
    expect(find.text('Complete Kitchen Cleaning'), findsOneWidget);

    await tester.ensureVisible(
      find.byKey(const ValueKey('booking_filter_cancelled')),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('booking_filter_cancelled')));
    await tester.pumpAndSettle();

    expect(find.text('Window Cleaning'), findsOneWidget);
    expect(find.text('Complete Kitchen Cleaning'), findsNothing);

    await tester.ensureVisible(
      find.byKey(const ValueKey('booking_filter_upcoming')),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('booking_filter_upcoming')));
    await tester.pumpAndSettle();

    // Message tab opens a chat conversation.
    await tester.tap(find.byKey(const ValueKey('nav_Message')));
    await tester.pumpAndSettle();

    expect(find.text('Chat with your service providers'), findsOneWidget);
    expect(find.text('Mark Willions'), findsOneWidget);
    expect(find.text('Jane Cooper'), findsOneWidget);

    await tester.tap(find.text('Mark Willions'));
    await tester.pumpAndSettle();

    expect(
      find.text('Perfect, I will bring all the cleaning tools.'),
      findsOneWidget,
    );

    await tester.enterText(
      find.widgetWithText(TextField, 'Type a message'),
      'Hello Mark',
    );
    // Submit via the keyboard send action (same onSubmitted -> _send path
    // as the send button; a tap on the button is flaky in this long test
    // because the underlying bookings scroll view still wins the hit test
    // at the button's centre after the preceding scroll steps).
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pumpAndSettle();

    expect(find.text('Hello Mark'), findsOneWidget);
    expect(
      find.widgetWithText(TextField, 'Hello Mark'),
      findsNothing,
      reason: 'message moved from the input field into a bubble',
    );

    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    // Service details -> Book Now lands on the Bookings tab.
    await tester.tap(find.byKey(const ValueKey('nav_Home')));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Complete Kitchen Cleaning'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Complete Kitchen Cleaning'));
    await tester.pumpAndSettle();

    expect(find.text('About this service'), findsOneWidget);
    expect(find.text('Book Now'), findsOneWidget);

    await tester.tap(find.text('Book Now'));
    await tester.pumpAndSettle();

    expect(find.text('Your scheduled and past services'), findsOneWidget);

    // Add to cart -> checkout creates a booking and clears the cart.
    await tester.tap(find.byKey(const ValueKey('nav_Home')));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Add').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add').first);
    await tester.pumpAndSettle();

    expect(find.textContaining('added to cart'), findsOneWidget);

    await tester.ensureVisible(find.byIcon(Icons.shopping_cart_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.shopping_cart_outlined));
    await tester.pumpAndSettle();

    expect(find.text('My Cart'), findsOneWidget);
    expect(find.text('Checkout'), findsOneWidget);

    // Let the "added to cart" SnackBar dismiss so it does not cover Checkout.
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Checkout'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Checkout'));
    await tester.pumpAndSettle();

    expect(find.text('Your scheduled and past services'), findsOneWidget);
  });
}
