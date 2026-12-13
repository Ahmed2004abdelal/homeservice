import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import 'package:homeservice/core/helper/extensions.dart';
import 'package:homeservice/core/helper/responsive.dart';
import 'package:homeservice/core/routing/routs.dart';
import 'package:homeservice/core/theme/app_colors.dart';
import 'package:homeservice/core/theme/app_text_style.dart';
import 'package:homeservice/features/auth/logic/login_cubit.dart';
import 'package:homeservice/features/auth/logic/login_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  void _submit() {
    FocusScope.of(context).unfocus();
    if (_formKey.currentState?.validate() ?? false) {
      context.read<LoginCubit>().login();
    }
  }

  void _showComingSoon(String feature) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$feature is coming soon.')));
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: BlocListener<LoginCubit, LoginState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          if (state.status == LoginStatus.success) {
            context.pushNamedAndRemoveUntil(
              Routes.home,
              predicate: (route) => false,
            );
          } else if (state.status == LoginStatus.failure) {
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
                context.sc(63),
                context.sc(20),
                context.sc(10),
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: context.sc(335)),
                  child: Form(
                    key: _formKey,
                    child: BlocBuilder<LoginCubit, LoginState>(
                      builder: (context, state) {
                        final cubit = context.read<LoginCubit>();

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
                              'Welcome Back',
                              textAlign: TextAlign.center,
                              style: AppTextStyle.font24TextPrimaryBold.scaled(
                                context,
                              ),
                            ),
                            SizedBox(height: context.sc(5)),
                            Text(
                              'Log in to your account using\n'
                              'mobile number or social networks',
                              textAlign: TextAlign.center,
                              style: AppTextStyle.font14TextMutedLight.scaled(
                                context,
                              ),
                            ),
                            SizedBox(height: context.sc(20)),
                            _SocialButton(
                              label: 'Login with Apple',
                              icon: Icon(
                                Icons.apple,
                                size: context.sc(20),
                                color: AppColors.textPrimary,
                              ),
                              onTap: () => _showComingSoon('Apple login'),
                            ),
                            SizedBox(height: context.sc(16)),
                            _SocialButton(
                              label: 'Login with Google',
                              icon: SvgPicture.asset(
                                'assets/icons/google.svg',
                                width: context.sc(20),
                                height: context.sc(20),
                                excludeFromSemantics: true,
                              ),
                              onTap: () => _showComingSoon('Google login'),
                            ),
                            SizedBox(height: context.sc(20)),
                            const _SocialDivider(),
                            SizedBox(height: context.sc(20)),
                            _LoginField(
                              hint: 'Enter Mobile Number',
                              controller: cubit.mobileController,
                              keyboardType: TextInputType.phone,
                              textInputAction: TextInputAction.next,
                              autofillHints: const [
                                AutofillHints.telephoneNumber,
                              ],
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp(r'[0-9+\-() ]'),
                                ),
                              ],
                              validator: _validateMobile,
                            ),
                            SizedBox(height: context.sc(16)),
                            _LoginField(
                              hint: 'Password',
                              controller: cubit.passwordController,
                              obscureText: state.obscurePassword,
                              onToggleObscure: cubit.togglePasswordVisibility,
                              textInputAction: TextInputAction.done,
                              autofillHints: const [AutofillHints.password],
                              validator: _validatePassword,
                              onSubmitted: (_) => _submit(),
                            ),
                            SizedBox(height: context.sc(10)),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Semantics(
                                button: true,
                                child: GestureDetector(
                                  onTap: () =>
                                      _showComingSoon('Forgot password'),
                                  child: Text(
                                    'Forgot Password ?',
                                    style: AppTextStyle.font14PrimaryLight
                                        .scaled(context),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: context.sc(30)),
                            SizedBox(
                              height: context.sc(56),
                              child: FilledButton(
                                onPressed: state.status == LoginStatus.loading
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
                                child: state.status == LoginStatus.loading
                                    ? SizedBox(
                                        width: context.sc(20),
                                        height: context.sc(20),
                                        child: const CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: AppColors.textOnPrimary,
                                        ),
                                      )
                                    : Text(
                                        'Login',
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
                                  'Didn’t have an account? ',
                                  style: AppTextStyle.font14TextPrimaryLight
                                      .scaled(context),
                                ),
                                GestureDetector(
                                  onTap: () => context.pushNamed(Routes.signup),
                                  child: Text(
                                    'Signup',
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
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final Widget icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(context.sc(10));

    return SizedBox(
      height: context.sc(56),
      child: Material(
        color: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: const BorderSide(color: AppColors.inactive),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                icon,
                SizedBox(width: context.sc(10)),
                Text(
                  label,
                  style: AppTextStyle.font16TextPrimaryLight.scaled(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SocialDivider extends StatelessWidget {
  const _SocialDivider();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: double.infinity,
            height: 1,
            color: AppColors.inactive,
          ),
          Container(
            color: AppColors.surface,
            padding: EdgeInsets.symmetric(horizontal: context.sc(12)),
            child: Text(
              'Or continue with social account',
              textAlign: TextAlign.center,
              style: AppTextStyle.font14TextMutedLight.scaled(context),
            ),
          ),
        ],
      ),
    );
  }
}

class _LoginField extends StatelessWidget {
  const _LoginField({
    required this.hint,
    required this.controller,
    required this.validator,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.obscureText = false,
    this.onToggleObscure,
    this.autofillHints,
    this.onSubmitted,
  });

  final String hint;
  final TextEditingController controller;
  final FormFieldValidator<String> validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final bool obscureText;
  final VoidCallback? onToggleObscure;
  final Iterable<String>? autofillHints;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      validator: (_) => validator(controller.text),
      builder: (field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: context.sc(56),
              padding: EdgeInsets.symmetric(horizontal: context.sc(16)),
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(context.sc(10)),
                border: Border.all(
                  color: field.hasError ? AppColors.error : AppColors.inactive,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      obscureText: obscureText,
                      keyboardType: keyboardType,
                      textInputAction: textInputAction,
                      inputFormatters: inputFormatters,
                      autofillHints: autofillHints,
                      cursorColor: AppColors.primary,
                      style: AppTextStyle.font16TextPrimaryLight.scaled(
                        context,
                      ),
                      onChanged: (value) {
                        field.didChange(value);
                        if (field.hasError) field.validate();
                      },
                      onSubmitted: onSubmitted,
                      decoration: InputDecoration(
                        isCollapsed: true,
                        contentPadding: EdgeInsets.zero,
                        border: InputBorder.none,
                        hintText: hint,
                        hintStyle: AppTextStyle.font16TextPlaceholderLight
                            .scaled(context),
                      ),
                    ),
                  ),
                  if (onToggleObscure != null) ...[
                    SizedBox(width: context.sc(10)),
                    Padding(
                      padding: EdgeInsets.only(right: context.sc(4)),
                      child: Semantics(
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
                            excludeFromSemantics: true,
                          ),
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
