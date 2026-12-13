import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeservice/features/bookings/data/models/booking_model.dart';
import 'package:homeservice/features/home/data/models/category_model.dart';
import 'package:homeservice/features/home/data/models/service_model.dart';

part 'home_state.freezed.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default(0) int selectedTabIndex,
    @Default(0) int cartCount,
    @Default('') String categoryQuery,
    @Default([]) List<CategoryModel> categories,
    @Default([]) List<ServiceModel> bestServices,
    @Default([]) List<ServiceModel> cartItems,
    @Default([]) List<BookingModel> bookings,
    @Default(HomeStatus.initial) HomeStatus status,
  }) = _HomeState;
}

enum HomeStatus { initial, success }
