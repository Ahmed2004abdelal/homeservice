import 'package:homeservice/core/helper/responsive.dart';
import 'package:homeservice/core/theme/app_colors.dart';
import 'package:homeservice/core/theme/app_text_style.dart';
import 'package:homeservice/core/utils/models/bottom_nav_bar_model.dart';
import 'package:material_ui/material_ui.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onTap,
  }) : assert(items.length > 0);

  final List<BottomNavBarModel> items;
  final int selectedIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: context.sc(64),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var index = 0; index < items.length; index++)
                Expanded(
                  child: _BottomNavItem(
                    item: items[index],
                    isSelected: index == selectedIndex,
                    onTap: () => onTap(index),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  const _BottomNavItem({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  final BottomNavBarModel item;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.primary : AppColors.textPrimary;
    final labelStyle = isSelected
        ? AppTextStyle.font11PrimaryRegular
        : AppTextStyle.font11TextBodyRegular;

    return Semantics(
      button: true,
      selected: isSelected,
      child: InkWell(
        key: ValueKey('nav_${item.label}'),
        onTap: onTap,
        splashColor: AppColors.primary.withValues(alpha: 0.08),
        highlightColor: AppColors.primary.withValues(alpha: 0.04),
        child: Stack(
          children: [
            if (isSelected)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    width: context.sc(24),
                    height: context.sc(2),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(context.sc(1)),
                    ),
                  ),
                ),
              ),
            Positioned.fill(
              child: Padding(
                padding: EdgeInsets.only(top: context.sc(16)),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ExcludeSemantics(
                      child: Icon(
                        item.icon,
                        size: context.sc(24),
                        color: color,
                      ),
                    ),
                    SizedBox(height: context.sc(4)),
                    SizedBox(
                      height: context.sc(18),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: context.sc(4),
                        ),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            item.label,
                            maxLines: 1,
                            style: labelStyle.scaled(context),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
