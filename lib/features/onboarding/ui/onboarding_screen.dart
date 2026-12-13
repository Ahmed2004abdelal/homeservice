import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:homeservice/core/helper/extensions.dart';
import 'package:homeservice/core/helper/responsive.dart';
import 'package:homeservice/core/routing/routs.dart';
import 'package:homeservice/core/theme/app_colors.dart';
import 'package:homeservice/core/theme/app_text_style.dart';
import 'package:homeservice/features/onboarding/data/models/onboarding_model.dart';
import 'package:homeservice/features/onboarding/logic/onboarding_cubit.dart';
import 'package:homeservice/features/onboarding/logic/onboarding_state.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.background,
      body: OnboardingView(),
    );
  }
}

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return BlocBuilder<OnboardingCubit, OnboardingState>(
      builder: (context, state) {
        final cubit = context.read<OnboardingCubit>();
        final item = cubit.currentItem;
        final isLast = cubit.isLast;

        return Column(
          children: [
            Expanded(
              child: Stack(
                clipBehavior: Clip.hardEdge,
                children: [
                  Positioned(
                    top: topInset + context.sc(20),
                    left: context.sc(21),
                    right: context.sc(21),
                    child: Image.asset(item.image, fit: BoxFit.fitWidth),
                  ),
                  Positioned(
                    top: topInset + context.sc(10),
                    right: context.sc(20),
                    child: _SkipButton(
                      onTap: () => context.pushReplacementNamed(Routes.login),
                    ),
                  ),
                ],
              ),
            ),
            _OnboardingCard(
              item: item,
              currentIndex: state.currentIndex,
              total: cubit.items.length,
              isLast: isLast,
              bottomInset: bottomInset,
              onNext: isLast
                  ? () => context.pushReplacementNamed(Routes.login)
                  : cubit.next,
            ),
          ],
        );
      },
    );
  }
}

class _SkipButton extends StatelessWidget {
  const _SkipButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(context.sc(17));

    return Material(
      color: AppColors.primaryLight,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: SizedBox(
          width: context.sc(55),
          height: context.sc(34),
          child: Center(
            child: Text(
              'Skip',
              style: AppTextStyle.font14PrimaryDarkMedium.scaled(context),
            ),
          ),
        ),
      ),
    );
  }
}

class _OnboardingCard extends StatelessWidget {
  const _OnboardingCard({
    required this.item,
    required this.currentIndex,
    required this.total,
    required this.isLast,
    required this.bottomInset,
    required this.onNext,
  });

  final OnboardingModel item;
  final int currentIndex;
  final int total;
  final bool isLast;
  final double bottomInset;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(context.sc(20)),
        ),
      ),
      padding: EdgeInsets.only(
        top: context.sc(24),
        bottom: math.max(bottomInset + context.sc(10), context.sc(44)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: context.sc(40)),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: context.sc(270)),
              child: Text(
                item.title,
                textAlign: TextAlign.center,
                style: AppTextStyle.font28TextPrimaryBold.scaled(context),
              ),
            ),
          ),
          SizedBox(height: context.sc(8)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: context.sc(40)),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: context.sc(280)),
              child: Text(
                item.description,
                textAlign: TextAlign.center,
                style: AppTextStyle.font15TextSecondaryRegular.scaled(context),
              ),
            ),
          ),
          SizedBox(height: context.sc(20)),
          _DotsIndicator(currentIndex: currentIndex, total: total),
          SizedBox(height: context.sc(30)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: context.sc(20)),
            child: SizedBox(
              width: double.infinity,
              height: context.sc(56),
              child: FilledButton(
                onPressed: onNext,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.textOnPrimary,
                  elevation: 0,
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(context.sc(12)),
                  ),
                ),
                child: Text(
                  isLast ? 'Get Started' : 'Next',
                  style: AppTextStyle.font16TextOnPrimaryMedium.scaled(context),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DotsIndicator extends StatelessWidget {
  const _DotsIndicator({required this.currentIndex, required this.total});

  final int currentIndex;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (index) {
        final isActive = index == currentIndex;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          margin: EdgeInsets.symmetric(horizontal: context.sc(2.5)),
          width: context.sc(isActive ? 33 : 4),
          height: context.sc(4),
          decoration: BoxDecoration(
            color: isActive ? AppColors.primary : AppColors.inactive,
            borderRadius: BorderRadius.circular(context.sc(2)),
          ),
        );
      }),
    );
  }
}
