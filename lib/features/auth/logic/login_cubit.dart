import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginState());

  final TextEditingController mobileController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void togglePasswordVisibility() {
    emit(state.copyWith(obscurePassword: !state.obscurePassword));
  }

  Future<void> login() async {
    if (state.status == LoginStatus.loading) return;

    emit(state.copyWith(status: LoginStatus.loading, error: ''));

    // TODO: Replace with the real login API call.
    emit(state.copyWith(status: LoginStatus.success));
  }

  @override
  Future<void> close() {
    mobileController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
