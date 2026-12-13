import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homeservice/features/bookings/data/bookings_data.dart';
import 'package:homeservice/features/bookings/data/models/booking_model.dart';
import 'package:homeservice/features/home/data/home_data.dart';
import 'package:homeservice/features/home/data/models/service_model.dart';
import 'package:homeservice/features/home/logic/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeState()) {
    emit(
      state.copyWith(
        status: HomeStatus.success,
        categories: homeCategories,
        bestServices: homeBestServices,
        bookings: sampleBookings,
      ),
    );
  }

  void selectTab(int index) {
    if (index == state.selectedTabIndex) return;
    emit(state.copyWith(selectedTabIndex: index));
  }

  /// Flow: searching (or tapping a category) on Home opens the
  /// Categories tab filtered by [query].
  void searchCategory(String query) {
    emit(state.copyWith(categoryQuery: query, selectedTabIndex: 1));
  }

  void addToCart(ServiceModel service) {
    final items = [...state.cartItems, service];
    emit(state.copyWith(cartItems: items, cartCount: items.length));
  }

  void changeCartQuantity(ServiceModel service, int delta) {
    final items = [...state.cartItems];
    if (delta > 0) {
      items.add(service);
    } else {
      final index = items.indexWhere((item) => item.title == service.title);
      if (index >= 0) items.removeAt(index);
    }
    emit(state.copyWith(cartItems: items, cartCount: items.length));
  }

  void removeFromCart(ServiceModel service) {
    final items = state.cartItems
        .where((item) => item.title != service.title)
        .toList();
    emit(state.copyWith(cartItems: items, cartCount: items.length));
  }

  void bookService(ServiceModel service) {
    final booking = bookingFromService(_nextBookingId(), service);
    emit(state.copyWith(bookings: [booking, ...state.bookings]));
  }

  /// Flow: checkout turns every cart item into an upcoming booking.
  void checkout() {
    if (state.cartItems.isEmpty) return;
    final newBookings = state.cartItems
        .map((service) => bookingFromService(_nextBookingId(), service))
        .toList();
    emit(
      state.copyWith(
        bookings: [...newBookings, ...state.bookings],
        cartItems: const [],
        cartCount: 0,
        selectedTabIndex: 2,
      ),
    );
  }

  void cancelBooking(String bookingId) {
    emit(
      state.copyWith(
        bookings: state.bookings
            .map(
              (booking) => booking.id == bookingId
                  ? booking.copyWith(status: BookingStatus.cancelled)
                  : booking,
            )
            .toList(),
      ),
    );
  }

  String _nextBookingId() =>
      'booking-${DateTime.now().microsecondsSinceEpoch}-${state.bookings.length}';
}
