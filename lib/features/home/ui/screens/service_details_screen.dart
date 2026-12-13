import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homeservice/core/helper/extensions.dart';
import 'package:homeservice/core/helper/responsive.dart';
import 'package:homeservice/core/theme/app_colors.dart';
import 'package:homeservice/core/theme/app_text_style.dart';
import 'package:homeservice/features/home/data/models/service_model.dart';
import 'package:homeservice/features/home/logic/home_cubit.dart';
import 'package:material_ui/material_ui.dart';

class ServiceDetailsScreen extends StatelessWidget {
  const ServiceDetailsScreen({super.key, required this.service});

  final ServiceModel service;

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }

  void _addToCart(BuildContext context) {
    context.read<HomeCubit>().addToCart(service);
    _showMessage(context, '${service.title} added to cart.');
  }

  void _bookNow(BuildContext context) {
    final cubit = context.read<HomeCubit>();
    cubit.bookService(service);
    _showMessage(context, '${service.title} booked successfully.');
    cubit.selectTab(2);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  context.sc(20),
                  context.sc(12),
                  context.sc(20),
                  context.sc(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Semantics(
                          button: true,
                          label: 'Back',
                          excludeSemantics: true,
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: context.pop,
                            child: SizedBox(
                              width: context.sc(40),
                              height: context.sc(40),
                              child: Icon(
                                Icons.arrow_back_rounded,
                                size: context.sc(24),
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            'Service Details',
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyle.font16TextPrimarySemiBold
                                .scaled(context),
                          ),
                        ),
                        SizedBox(width: context.sc(40)),
                      ],
                    ),
                    SizedBox(height: context.sc(16)),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(context.sc(16)),
                      child: Image.asset(
                        service.imagePath,
                        height: context.sc(220),
                        width: double.infinity,
                        fit: BoxFit.cover,
                        filterQuality: FilterQuality.medium,
                      ),
                    ),
                    SizedBox(height: context.sc(16)),
                    Text(
                      service.title,
                      style: AppTextStyle.font24TextPrimaryBold.scaled(context),
                    ),
                    SizedBox(height: context.sc(8)),
                    Row(
                      children: [
                        for (var i = 0; i < 5; i++)
                          Icon(
                            Icons.star_rounded,
                            size: context.sc(16),
                            color: i < service.rating
                                ? AppColors.primary
                                : AppColors.inactive,
                          ),
                        SizedBox(width: context.sc(8)),
                        Text(
                          '(${service.reviews} Reviews)',
                          style: AppTextStyle.font11TextBodyRegular.scaled(
                            context,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: context.sc(12)),
                    Row(
                      children: [
                        ClipOval(
                          child: Image.asset(
                            service.providerImagePath,
                            width: context.sc(48),
                            height: context.sc(48),
                            fit: BoxFit.cover,
                            filterQuality: FilterQuality.medium,
                          ),
                        ),
                        SizedBox(width: context.sc(12)),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                service.providerName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyle.font14TextPrimarySemiBold
                                    .scaled(context),
                              ),
                              Text(
                                'Service Provider',
                                style: AppTextStyle.font11TextSubtleRegular
                                    .scaled(context),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: context.sc(20)),
                    Text(
                      'About this service',
                      style: AppTextStyle.font16TextPrimarySemiBold.scaled(
                        context,
                      ),
                    ),
                    SizedBox(height: context.sc(8)),
                    Text(
                      'Professional ${service.title.toLowerCase()} service '
                      'by ${service.providerName}. Book a trusted expert '
                      'and enjoy a clean, comfortable home without the hassle.',
                      style: AppTextStyle.font14TextSecondaryRegular.scaled(
                        context,
                      ),
                    ),
                    SizedBox(height: context.sc(16)),
                    _IncludedRow(
                      icon: Icons.verified_outlined,
                      label: 'Verified professional provider',
                    ),
                    SizedBox(height: context.sc(12)),
                    _IncludedRow(
                      icon: Icons.access_time_rounded,
                      label: 'Flexible booking time',
                    ),
                    SizedBox(height: context.sc(12)),
                    _IncludedRow(
                      icon: Icons.handyman_outlined,
                      label: 'All tools and products included',
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.fromLTRB(
                context.sc(20),
                context.sc(12),
                context.sc(20),
                context.sc(24),
              ),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '\$${service.price}',
                        style: AppTextStyle.font16TextPrimarySemiBold.scaled(
                          context,
                        ),
                      ),
                      Text(
                        '\$${service.oldPrice}',
                        style: AppTextStyle.font12TextSecondaryRegular.scaled(
                          context,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: context.sc(16)),
                  Expanded(
                    child: SizedBox(
                      height: context.sc(48),
                      child: FilledButton(
                        onPressed: () => _addToCart(context),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primaryLight,
                          foregroundColor: AppColors.primaryDark,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(context.sc(12)),
                          ),
                        ),
                        child: Text(
                          'Add to Cart',
                          style: AppTextStyle.font14PrimaryDarkMedium.scaled(
                            context,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: context.sc(8)),
                  Expanded(
                    child: SizedBox(
                      height: context.sc(48),
                      child: FilledButton(
                        onPressed: () => _bookNow(context),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.textOnPrimary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(context.sc(12)),
                          ),
                        ),
                        child: Text(
                          'Book Now',
                          style: AppTextStyle.font14TextPrimaryMedium
                              .scaled(context)
                              .copyWith(color: AppColors.textOnPrimary),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IncludedRow extends StatelessWidget {
  const _IncludedRow({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: context.sc(36),
          height: context.sc(36),
          decoration: BoxDecoration(
            color: AppColors.primaryLight,
            borderRadius: BorderRadius.circular(context.sc(10)),
          ),
          child: Icon(icon, size: context.sc(20), color: AppColors.primary),
        ),
        SizedBox(width: context.sc(12)),
        Expanded(
          child: Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyle.font14TextPrimaryRegular.scaled(context),
          ),
        ),
      ],
    );
  }
}
