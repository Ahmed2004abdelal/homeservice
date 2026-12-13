import 'package:homeservice/core/helper/responsive.dart';
import 'package:homeservice/core/theme/app_colors.dart';
import 'package:homeservice/core/theme/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.cartCount,
    required this.onCartTap,
  });

  final int cartCount;
  final VoidCallback onCartTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: context.sc(40),
      child: Row(
        children: [
          Container(
            width: context.sc(40),
            height: context.sc(40),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(context.sc(10)),
            ),
            child: Icon(
              Icons.location_on_outlined,
              size: context.sc(22),
              color: AppColors.primary,
            ),
          ),
          SizedBox(width: context.sc(11)),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Delivery Address',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.font11TextBodyRegular.scaled(context),
                ),
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        '2118 Thornridge California',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.font14TextPrimarySemiBold.scaled(
                          context,
                        ),
                      ),
                    ),
                    SizedBox(width: context.sc(4)),
                    Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: context.sc(18),
                      color: AppColors.textPrimary,
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(width: context.sc(8)),
          _CartButton(cartCount: cartCount, onTap: onCartTap),
        ],
      ),
    );
  }
}

class _CartButton extends StatelessWidget {
  const _CartButton({required this.cartCount, required this.onTap});

  final int cartCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Cart, $cartCount items',
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(context.sc(20)),
        child: SizedBox(
          width: context.sc(40),
          height: context.sc(40),
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: Icon(
                  Icons.shopping_cart_outlined,
                  size: context.sc(24),
                  color: AppColors.textPrimary,
                ),
              ),
              Positioned(
                top: context.sc(2),
                right: context.sc(-4),
                child: Container(
                  width: context.sc(16),
                  height: context.sc(16),
                  alignment: Alignment.center,
                  padding: EdgeInsets.all(context.sc(1)),
                  decoration: const BoxDecoration(
                    color: AppColors.notification,
                    shape: BoxShape.circle,
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      '$cartCount',
                      style: AppTextStyle.font9TextOnPrimaryBold.scaled(
                        context,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
