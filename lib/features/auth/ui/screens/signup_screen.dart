import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import 'package:homeservice/core/helper/extensions.dart';
import 'package:homeservice/core/helper/responsive.dart';
import 'package:homeservice/core/routing/routs.dart';
import 'package:homeservice/core/theme/app_colors.dart';
import 'package:homeservice/core/theme/app_text_style.dart';
import 'package:homeservice/features/auth/logic/signup_cubit.dart';
import 'package:homeservice/features/auth/logic/signup_state.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  void _submit() {
    FocusScope.of(context).unfocus();
    if (_formKey.currentState?.validate() ?? false) {
      context.read<SignupCubit>().signup();
    }
  }

  void _goToLogin() {
    if (Navigator.of(context).canPop()) {
      context.pop();
    } else {
      context.pushReplacementNamed(Routes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: BlocListener<SignupCubit, SignupState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          if (state.status == SignupStatus.success) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Account created successfully')),
            );
            _goToLogin();
          } else if (state.status == SignupStatus.failure) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.error)));
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.surface,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                context.sc(20),
                context.sc(53),
                context.sc(20),
                context.sc(10),
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: context.sc(335)),
                  child: Form(
                    key: _formKey,
                    child: BlocBuilder<SignupCubit, SignupState>(
                      builder: (context, state) {
                        final cubit = context.read<SignupCubit>();

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Center(
                              child: SvgPicture.asset(
                                'assets/icons/logo.svg',
                                width: context.sc(116),
                                height: context.sc(64),
                                semanticsLabel: 'Cleon',
                              ),
                            ),
                            SizedBox(height: context.sc(30)),
                            Text(
                              'Create New Account',
                              textAlign: TextAlign.center,
                              style: AppTextStyle.font24TextPrimaryBold.scaled(
                                context,
                              ),
                            ),
                            SizedBox(height: context.sc(5)),
                            Text(
                              'Set up your username and password.\n'
                              'You can always change it later.',
                              textAlign: TextAlign.center,
                              style: AppTextStyle.font14TextMutedLight.scaled(
                                context,
                              ),
                            ),
                            SizedBox(height: context.sc(20)),
                            _SignupField(
                              label: 'Enter Name',
                              controller: cubit.nameController,
                              keyboardType: TextInputType.name,
                              textInputAction: TextInputAction.next,
                              textCapitalization: TextCapitalization.words,
                              validator: _validateName,
                            ),
                            SizedBox(height: context.sc(20)),
                            _SignupField(
                              label: 'Email Address',
                              controller: cubit.emailController,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              autocorrect: false,
                              enableSuggestions: false,
                              validator: _validateEmail,
                            ),
                            SizedBox(height: context.sc(20)),
                            _SignupField(
                              label: 'Mobile Number',
                              controller: cubit.mobileController,
                              keyboardType: TextInputType.phone,
                              textInputAction: TextInputAction.next,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp(r'[0-9+\-() ]'),
                                ),
                              ],
                              validator: _validateMobile,
                            ),
                            SizedBox(height: context.sc(20)),
                            _SignupField(
                              label: 'Password',
                              controller: cubit.passwordController,
                              obscureText: state.obscurePassword,
                              onToggleObscure: cubit.togglePasswordVisibility,
                              textInputAction: TextInputAction.next,
                              autocorrect: false,
                              enableSuggestions: false,
                              validator: _validatePassword,
                            ),
                            SizedBox(height: context.sc(20)),
                            _SignupField(
                              label: 'Re-Enter Password',
                              controller: cubit.confirmPasswordController,
                              obscureText: state.obscureConfirmPassword,
                              onToggleObscure:
                                  cubit.toggleConfirmPasswordVisibility,
                              textInputAction: TextInputAction.done,
                              autocorrect: false,
                              enableSuggestions: false,
                              validator: _validateConfirmPassword,
                              onSubmitted: (_) => _submit(),
                            ),
                            SizedBox(height: context.sc(30)),
                            SizedBox(
                              height: context.sc(56),
                              child: FilledButton(
                                onPressed: state.status == SignupStatus.loading
                                    ? null
                                    : _submit,
                                style: FilledButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  disabledBackgroundColor: AppColors.primary
                                      .withValues(alpha: 0.6),
                                  foregroundColor: AppColors.textOnPrimary,
                                  disabledForegroundColor:
                                      AppColors.textOnPrimary,
                                  elevation: 0,
                                  padding: EdgeInsets.zero,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      context.sc(10),
                                    ),
                                  ),
                                ),
                                child: state.status == SignupStatus.loading
                                    ? SizedBox(
                                        width: context.sc(20),
                                        height: context.sc(20),
                                        child: const CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: AppColors.textOnPrimary,
                                        ),
                                      )
                                    : Text(
                                        'Signup',
                                        style: AppTextStyle
                                            .font16TextOnPrimaryLight
                                            .scaled(context),
                                      ),
                              ),
                            ),
                            SizedBox(height: context.sc(10)),
                            Wrap(
                              alignment: WrapAlignment.center,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  'Already have an account? ',
                                  style: AppTextStyle.font14TextPrimaryLight
                                      .scaled(context),
                                ),
                                GestureDetector(
                                  onTap: _goToLogin,
                                  child: Text(
                                    'Login',
                                    style: AppTextStyle.font14PrimaryLight
                                        .scaled(context),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String? _validateName(String? value) {
    final name = value?.trim() ?? '';
    if (name.isEmpty) return 'Enter your name';
    if (name.length < 3) return 'Name is too short';
    return null;
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Enter your email address';
    final emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailPattern.hasMatch(email)) return 'Enter a valid email address';
    return null;
  }

  String? _validateMobile(String? value) {
    final digits = (value ?? '').replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) return 'Enter your mobile number';
    if (digits.length < 10) return 'Enter a valid mobile number';
    return null;
  }

  String? _validatePassword(String? value) {
    final password = value ?? '';
    if (password.isEmpty) return 'Enter your password';
    if (password.length < 8) return 'Password must be at least 8 characters';
    return null;
  }

  String? _validateConfirmPassword(String? value) {
    final confirmPassword = value ?? '';
    if (confirmPassword.isEmpty) return 'Re-enter your password';
    if (confirmPassword !=
        context.read<SignupCubit>().passwordController.text) {
      return 'Passwords do not match';
    }
    return null;
  }
}

class _SignupField extends StatelessWidget {
  const _SignupField({
    required this.label,
    required this.controller,
    required this.validator,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters,
    this.obscureText = false,
    this.onToggleObscure,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.onSubmitted,
  });

  final String label;
  final TextEditingController controller;
  final FormFieldValidator<String> validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final bool obscureText;
  final VoidCallback? onToggleObscure;
  final bool autocorrect;
  final bool enableSuggestions;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      validator: (value) => validator(controller.text),
      builder: (field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: context.sc(56),
              padding: EdgeInsets.symmetric(
                horizontal: context.sc(16),
                vertical: context.sc(8),
              ),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(context.sc(10)),
                border: Border.all(
                  color: field.hasError ? AppColors.error : AppColors.primary,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.font11PrimaryLight.scaled(
                            context,
                          ),
                        ),
                        SizedBox(height: context.sc(2)),
                        Expanded(
                          child: TextField(
                            controller: controller,
                            obscureText: obscureText,
                            keyboardType: keyboardType,
                            textInputAction: textInputAction,
                            textCapitalization: textCapitalization,
                            inputFormatters: inputFormatters,
                            autocorrect: autocorrect,
                            enableSuggestions: enableSuggestions,
                            cursorColor: AppColors.primary,
                            style: AppTextStyle.font16TextPrimaryLight.scaled(
                              context,
                            ),
                            onChanged: (value) {
                              field.didChange(value);
                              if (field.hasError) field.validate();
                            },
                            onSubmitted: onSubmitted,
                            decoration: const InputDecoration(
                              isCollapsed: true,
                              contentPadding: EdgeInsets.zero,
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (onToggleObscure != null) ...[
                    SizedBox(width: context.sc(10)),
                    Semantics(
                      button: true,
                      label: obscureText ? 'Show password' : 'Hide password',
                      child: GestureDetector(
                        onTap: onToggleObscure,
                        behavior: HitTestBehavior.opaque,
                        child: SvgPicture.asset(
                          obscureText
                              ? 'assets/icons/eye_slash.svg'
                              : 'assets/icons/eye.svg',
                          width: context.sc(24),
                          height: context.sc(24),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (field.hasError) ...[
              SizedBox(height: context.sc(4)),
              Padding(
                padding: EdgeInsets.only(left: context.sc(16)),
                child: Text(
                  field.errorText ?? '',
                  style: AppTextStyle.font11ErrorRegular.scaled(context),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
