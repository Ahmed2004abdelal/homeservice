// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeState {

 int get selectedTabIndex; int get cartCount; String get categoryQuery; List<CategoryModel> get categories; List<ServiceModel> get bestServices; List<ServiceModel> get cartItems; List<BookingModel> get bookings; HomeStatus get status;
/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeStateCopyWith<HomeState> get copyWith => _$HomeStateCopyWithImpl<HomeState>(this as HomeState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HomeState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeState&&(identical(other.selectedTabIndex, _this.selectedTabIndex) || other.selectedTabIndex == _this.selectedTabIndex)&&(identical(other.cartCount, _this.cartCount) || other.cartCount == _this.cartCount)&&(identical(other.categoryQuery, _this.categoryQuery) || other.categoryQuery == _this.categoryQuery)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&const DeepCollectionEquality().equals(other.bestServices, _this.bestServices)&&const DeepCollectionEquality().equals(other.cartItems, _this.cartItems)&&const DeepCollectionEquality().equals(other.bookings, _this.bookings)&&(identical(other.status, _this.status) || other.status == _this.status));
}


@override
int get hashCode {
  final _this = this as HomeState;
  return Object.hash(runtimeType,_this.selectedTabIndex,_this.cartCount,_this.categoryQuery,const DeepCollectionEquality().hash(_this.categories),const DeepCollectionEquality().hash(_this.bestServices),const DeepCollectionEquality().hash(_this.cartItems),const DeepCollectionEquality().hash(_this.bookings),_this.status);
}

@override
String toString() {
  final _this = this as HomeState;
  return 'HomeState(selectedTabIndex: ${_this.selectedTabIndex}, cartCount: ${_this.cartCount}, categoryQuery: ${_this.categoryQuery}, categories: ${_this.categories}, bestServices: ${_this.bestServices}, cartItems: ${_this.cartItems}, bookings: ${_this.bookings}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $HomeStateCopyWith<$Res>  {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) _then) = _$HomeStateCopyWithImpl;
@useResult
$Res call({
 int selectedTabIndex, int cartCount, String categoryQuery, List<CategoryModel> categories, List<ServiceModel> bestServices, List<ServiceModel> cartItems, List<BookingModel> bookings, HomeStatus status
});




}
/// @nodoc
class _$HomeStateCopyWithImpl<$Res>
    implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._self, this._then);

  final HomeState _self;
  final $Res Function(HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedTabIndex = null,Object? cartCount = null,Object? categoryQuery = null,Object? categories = null,Object? bestServices = null,Object? cartItems = null,Object? bookings = null,Object? status = null,}) {
  return _then(HomeState(
selectedTabIndex: null == selectedTabIndex ? _self.selectedTabIndex : selectedTabIndex // ignore: cast_nullable_to_non_nullable
as int,cartCount: null == cartCount ? _self.cartCount : cartCount // ignore: cast_nullable_to_non_nullable
as int,categoryQuery: null == categoryQuery ? _self.categoryQuery : categoryQuery // ignore: cast_nullable_to_non_nullable
as String,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryModel>,bestServices: null == bestServices ? _self.bestServices : bestServices // ignore: cast_nullable_to_non_nullable
as List<ServiceModel>,cartItems: null == cartItems ? _self.cartItems : cartItems // ignore: cast_nullable_to_non_nullable
as List<ServiceModel>,bookings: null == bookings ? _self.bookings : bookings // ignore: cast_nullable_to_non_nullable
as List<BookingModel>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as HomeStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeState].
extension HomeStatePatterns on HomeState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeState value)  $default,){
final _that = this;
switch (_that) {
case _HomeState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeState value)?  $default,){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int selectedTabIndex,  int cartCount,  String categoryQuery,  List<CategoryModel> categories,  List<ServiceModel> bestServices,  List<ServiceModel> cartItems,  List<BookingModel> bookings,  HomeStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.selectedTabIndex,_that.cartCount,_that.categoryQuery,_that.categories,_that.bestServices,_that.cartItems,_that.bookings,_that.status);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int selectedTabIndex,  int cartCount,  String categoryQuery,  List<CategoryModel> categories,  List<ServiceModel> bestServices,  List<ServiceModel> cartItems,  List<BookingModel> bookings,  HomeStatus status)  $default,) {final _that = this;
switch (_that) {
case _HomeState():
return $default(_that.selectedTabIndex,_that.cartCount,_that.categoryQuery,_that.categories,_that.bestServices,_that.cartItems,_that.bookings,_that.status);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int selectedTabIndex,  int cartCount,  String categoryQuery,  List<CategoryModel> categories,  List<ServiceModel> bestServices,  List<ServiceModel> cartItems,  List<BookingModel> bookings,  HomeStatus status)?  $default,) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.selectedTabIndex,_that.cartCount,_that.categoryQuery,_that.categories,_that.bestServices,_that.cartItems,_that.bookings,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _HomeState implements HomeState {
  const _HomeState({this.selectedTabIndex = 0, this.cartCount = 0, this.categoryQuery = '',  List<CategoryModel> categories = const [],  List<ServiceModel> bestServices = const [],  List<ServiceModel> cartItems = const [],  List<BookingModel> bookings = const [], this.status = HomeStatus.initial}): _categories = categories,_bestServices = bestServices,_cartItems = cartItems,_bookings = bookings;
  

@override@JsonKey() final  int selectedTabIndex;
@override@JsonKey() final  int cartCount;
@override@JsonKey() final  String categoryQuery;
 final  List<CategoryModel> _categories;
@override@JsonKey() List<CategoryModel> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

 final  List<ServiceModel> _bestServices;
@override@JsonKey() List<ServiceModel> get bestServices {
  if (_bestServices is EqualUnmodifiableListView) return _bestServices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bestServices);
}

 final  List<ServiceModel> _cartItems;
@override@JsonKey() List<ServiceModel> get cartItems {
  if (_cartItems is EqualUnmodifiableListView) return _cartItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cartItems);
}

 final  List<BookingModel> _bookings;
@override@JsonKey() List<BookingModel> get bookings {
  if (_bookings is EqualUnmodifiableListView) return _bookings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bookings);
}

@override@JsonKey() final  HomeStatus status;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeStateCopyWith<_HomeState> get copyWith => __$HomeStateCopyWithImpl<_HomeState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeState&&(identical(other.selectedTabIndex, selectedTabIndex) || other.selectedTabIndex == selectedTabIndex)&&(identical(other.cartCount, cartCount) || other.cartCount == cartCount)&&(identical(other.categoryQuery, categoryQuery) || other.categoryQuery == categoryQuery)&&const DeepCollectionEquality().equals(other.categories, _categories)&&const DeepCollectionEquality().equals(other.bestServices, _bestServices)&&const DeepCollectionEquality().equals(other.cartItems, _cartItems)&&const DeepCollectionEquality().equals(other.bookings, _bookings)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,selectedTabIndex,cartCount,categoryQuery,const DeepCollectionEquality().hash(_categories),const DeepCollectionEquality().hash(_bestServices),const DeepCollectionEquality().hash(_cartItems),const DeepCollectionEquality().hash(_bookings),status);
}

@override
String toString() {
    return 'HomeState(selectedTabIndex: $selectedTabIndex, cartCount: $cartCount, categoryQuery: $categoryQuery, categories: $categories, bestServices: $bestServices, cartItems: $cartItems, bookings: $bookings, status: $status)';
}


}

/// @nodoc
abstract mixin class _$HomeStateCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$HomeStateCopyWith(_HomeState value, $Res Function(_HomeState) _then) = __$HomeStateCopyWithImpl;
@override @useResult
$Res call({
 int selectedTabIndex, int cartCount, String categoryQuery, List<CategoryModel> categories, List<ServiceModel> bestServices, List<ServiceModel> cartItems, List<BookingModel> bookings, HomeStatus status
});




}
/// @nodoc
class __$HomeStateCopyWithImpl<$Res>
    implements _$HomeStateCopyWith<$Res> {
  __$HomeStateCopyWithImpl(this._self, this._then);

  final _HomeState _self;
  final $Res Function(_HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedTabIndex = null,Object? cartCount = null,Object? categoryQuery = null,Object? categories = null,Object? bestServices = null,Object? cartItems = null,Object? bookings = null,Object? status = null,}) {
  return _then(_HomeState(
selectedTabIndex: null == selectedTabIndex ? _self.selectedTabIndex : selectedTabIndex // ignore: cast_nullable_to_non_nullable
as int,cartCount: null == cartCount ? _self.cartCount : cartCount // ignore: cast_nullable_to_non_nullable
as int,categoryQuery: null == categoryQuery ? _self.categoryQuery : categoryQuery // ignore: cast_nullable_to_non_nullable
as String,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryModel>,bestServices: null == bestServices ? _self._bestServices : bestServices // ignore: cast_nullable_to_non_nullable
as List<ServiceModel>,cartItems: null == cartItems ? _self._cartItems : cartItems // ignore: cast_nullable_to_non_nullable
as List<ServiceModel>,bookings: null == bookings ? _self._bookings : bookings // ignore: cast_nullable_to_non_nullable
as List<BookingModel>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as HomeStatus,
  ));
}


}

// dart format on
