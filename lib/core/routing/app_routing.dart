import 'package:material_ui/material_ui.dart';
import 'package:homeservice/core/routing/routs.dart';
import 'package:homeservice/features/auth/logic/login_cubit.dart';
import 'package:homeservice/features/auth/logic/signup_cubit.dart';
import 'package:homeservice/features/auth/ui/screens/login_screen.dart';
import 'package:homeservice/features/auth/ui/screens/signup_screen.dart';
import 'package:homeservice/features/home/logic/home_cubit.dart';
import 'package:homeservice/features/home/ui/screens/home_screen.dart';
import 'package:homeservice/features/onboarding/data/models/onboarding_model.dart';
import 'package:homeservice/features/onboarding/logic/onboarding_cubit.dart';
import 'package:homeservice/features/onboarding/ui/onboarding_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRouting {
  const AppRouting._();

  static Route getRouting(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onboarding:
        return MaterialPageRoute(
          builder: (_) => BlocProvider<OnboardingCubit>(
            create: (_) => OnboardingCubit(onboardingData),
            child: const OnboardingScreen(),
          ),
        );
      case Routes.login:
        return MaterialPageRoute(
          builder: (_) => BlocProvider<LoginCubit>(
            create: (_) => LoginCubit(),
            child: const LoginScreen(),
          ),
        );
      case Routes.signup:
        return MaterialPageRoute(
          builder: (_) => BlocProvider<SignupCubit>(
            create: (_) => SignupCubit(),
            child: const SignupScreen(),
          ),
        );
      case Routes.home:
        return MaterialPageRoute(
          builder: (_) => BlocProvider<HomeCubit>(
            create: (_) => HomeCubit(),
            child: const HomeScreen(),
          ),
        );
      default:
        return _unknown();
    }
  }

  static Route _unknown() {
    return MaterialPageRoute(
      builder: (_) =>
          const Scaffold(body: Center(child: Text('Unknown route'))),
    );
  }
}
