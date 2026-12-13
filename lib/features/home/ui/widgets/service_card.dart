import 'package:homeservice/core/helper/responsive.dart';
import 'package:homeservice/core/theme/app_colors.dart';
import 'package:homeservice/core/theme/app_text_style.dart';
import 'package:homeservice/features/home/data/models/service_model.dart';
import 'package:material_ui/material_ui.dart';

class ServiceCard extends StatelessWidget {
  const ServiceCard({
    super.key,
    required this.service,
    required this.onAdd,
    this.onTap,
  });

  final ServiceModel service;
  final ValueChanged<ServiceModel> onAdd;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final card = Container(
      foregroundDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(context.sc(12)),
        border: Border.all(color: AppColors.border, width: context.sc(1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: context.sc(147),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(context.sc(12)),
              child: Image.asset(
                service.imagePath,
                fit: BoxFit.cover,
                filterQuality: FilterQuality.medium,
              ),
            ),
          ),
          SizedBox(height: context.sc(11)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: context.sc(10)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: context.sc(18),
                  child: Row(
                    children: [
                      for (var index = 0; index < 5; index++)
                        SizedBox(
                          width: context.sc(20),
                          child: Center(
                            child: Icon(
                              Icons.star_rounded,
                              size: context.sc(14),
                              color: index < service.rating
                                  ? AppColors.primary
                                  : AppColors.inactive,
                            ),
                          ),
                        ),
                      SizedBox(width: context.sc(8)),
                      Expanded(
                        child: Text(
                          '(${service.reviews} Reviews)',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.font11TextBodyRegular.scaled(
                            context,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: context.sc(7)),
                SizedBox(
                  height: context.sc(24),
                  child: Text(
                    service.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.font16TextPrimarySemiBold.scaled(
                      context,
                    ),
                  ),
                ),
                SizedBox(height: context.sc(6)),
                SizedBox(
                  height: context.sc(21),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '\$${service.price}',
                        style: AppTextStyle.font14TextPrimaryMedium.scaled(
                          context,
                        ),
                      ),
                      SizedBox(width: context.sc(6)),
                      Text(
                        '\$${service.oldPrice}',
                        style: AppTextStyle.font12TextSecondaryRegular.scaled(
                          context,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: context.sc(11)),
                SizedBox(
                  height: context.sc(40),
                  child: Row(
                    children: [
                      ClipOval(
                        child: Image.asset(
                          service.providerImagePath,
                          width: context.sc(40),
                          height: context.sc(40),
                          fit: BoxFit.cover,
                          filterQuality: FilterQuality.medium,
                        ),
                      ),
                      SizedBox(width: context.sc(8)),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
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
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyle.font11TextSubtleRegular
                                  .scaled(context),
                            ),
                          ],
                        ),
                      ),
                      Semantics(
                        button: true,
                        label: 'Add ${service.title}',
                        excludeSemantics: true,
                        child: SizedBox(
                          width: context.sc(68),
                          height: context.sc(40),
                          child: FilledButton(
                            onPressed: () => onAdd(service),
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: AppColors.textOnPrimary,
                              elevation: 0,
                              padding: EdgeInsets.zero,
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  context.sc(8),
                                ),
                              ),
                            ),
                            child: Text(
                              'Add',
                              style: AppTextStyle.font12TextOnPrimaryMedium
                                  .scaled(context),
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
          SizedBox(height: context.sc(12)),
        ],
      ),
    );

    if (onTap == null) return card;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: card,
    );
  }
}
