import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/models/onboarding_model.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(this.items) : super(const OnboardingState());

  final List<OnboardingModel> items;

  OnboardingModel get currentItem {
    final index = state.currentIndex;
    if (index < 0 || index >= items.length) return items.first;
    return items[index];
  }

  bool get isLast => state.currentIndex >= items.length - 1;

  void next() {
    if (isLast) return;
    emit(state.copyWith(currentIndex: state.currentIndex + 1));
  }

  void previous() {
    if (state.currentIndex > 0) {
      emit(state.copyWith(currentIndex: state.currentIndex - 1));
    }
  }
}
