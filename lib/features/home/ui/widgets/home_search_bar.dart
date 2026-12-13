import 'package:homeservice/core/helper/responsive.dart';
import 'package:homeservice/core/theme/app_colors.dart';
import 'package:homeservice/core/theme/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({
    super.key,
    required this.onFilterTap,
    required this.onSubmitted,
  });

  final VoidCallback onFilterTap;
  final ValueChanged<String> onSubmitted;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: context.sc(50),
            padding: EdgeInsets.symmetric(horizontal: context.sc(12)),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(context.sc(12)),
              border: Border.all(color: AppColors.inactive),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.search_rounded,
                  size: context.sc(24),
                  color: AppColors.textPrimary,
                ),
                SizedBox(width: context.sc(8)),
                Expanded(
                  child: TextField(
                    textInputAction: TextInputAction.search,
                    onSubmitted: onSubmitted,
                    cursorColor: AppColors.primary,
                    style: AppTextStyle.font14TextPrimaryRegular.scaled(
                      context,
                    ),
                    decoration: InputDecoration(
                      isCollapsed: true,
                      border: InputBorder.none,
                      hintText: 'Search',
                      hintStyle: AppTextStyle.font14TextSecondaryRegular.scaled(
                        context,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(width: context.sc(10)),
        Semantics(
          button: true,
          label: 'Filters',
          excludeSemantics: true,
          child: Material(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(context.sc(12)),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              key: const ValueKey('home_filter_button'),
              onTap: onFilterTap,
              child: SizedBox(
                width: context.sc(50),
                height: context.sc(50),
                child: Icon(
                  Icons.tune_rounded,
                  size: context.sc(24),
                  color: AppColors.textOnPrimary,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
