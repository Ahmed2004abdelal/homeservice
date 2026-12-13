import 'package:freezed_annotation/freezed_annotation.dart';

part 'signup_state.freezed.dart';

@freezed
abstract class SignupState with _$SignupState {
  const factory SignupState({
    @Default(SignupStatus.initial) SignupStatus status,
    @Default('') String error,
    @Default(true) bool obscurePassword,
    @Default(true) bool obscureConfirmPassword,
  }) = _SignupState;
}

enum SignupStatus { initial, loading, success, failure }
