import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homeservice/core/helper/extensions.dart';
import 'package:homeservice/core/helper/responsive.dart';
import 'package:homeservice/core/theme/app_colors.dart';
import 'package:homeservice/core/theme/app_text_style.dart';
import 'package:homeservice/features/home/data/models/service_model.dart';
import 'package:homeservice/features/home/logic/home_cubit.dart';
import 'package:homeservice/features/home/logic/home_state.dart';
import 'package:material_ui/material_ui.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  void _checkout(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Booking confirmed. See you soon!'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    context.read<HomeCubit>().checkout();
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            final grouped = <String, (ServiceModel, int)>{};
            for (final item in state.cartItems) {
              final existing = grouped[item.title];
              grouped[item.title] = (item, (existing?.$2 ?? 0) + 1);
            }
            final entries = grouped.values.toList();
            final total = entries.fold<int>(
              0,
              (sum, entry) => sum + entry.$1.price * entry.$2,
            );

            if (entries.isEmpty) {
              return Column(
                children: [
                  _CartHeader(onBack: context.pop),
                  Expanded(
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: context.sc(32),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.shopping_cart_outlined,
                              size: context.sc(56),
                              color: AppColors.primary,
                            ),
                            SizedBox(height: context.sc(16)),
                            Text(
                              'Your cart is empty',
                              textAlign: TextAlign.center,
                              style: AppTextStyle.font16TextPrimarySemiBold
                                  .scaled(context),
                            ),
                            SizedBox(height: context.sc(24)),
                            SizedBox(
                              height: context.sc(48),
                              width: double.infinity,
                              child: FilledButton(
                                onPressed: context.pop,
                                style: FilledButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  foregroundColor: AppColors.textOnPrimary,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      context.sc(12),
                                    ),
                                  ),
                                ),
                                child: Text(
                                  'Browse Services',
                                  style: AppTextStyle.font14TextPrimaryMedium
                                      .scaled(context)
                                      .copyWith(color: AppColors.textOnPrimary),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }

            return Column(
              children: [
                _CartHeader(onBack: context.pop),
                Expanded(
                  child: ListView.separated(
                    padding: EdgeInsets.fromLTRB(
                      context.sc(20),
                      context.sc(16),
                      context.sc(20),
                      context.sc(16),
                    ),
                    itemCount: entries.length,
                    separatorBuilder: (_, _) =>
                        SizedBox(height: context.sc(12)),
                    itemBuilder: (context, index) {
                      final (service, quantity) = entries[index];
                      return _CartItemTile(
                        service: service,
                        quantity: quantity,
                        onIncrement: () => context
                            .read<HomeCubit>()
                            .changeCartQuantity(service, 1),
                        onDecrement: () => context
                            .read<HomeCubit>()
                            .changeCartQuantity(service, -1),
                        onRemove: () =>
                            context.read<HomeCubit>().removeFromCart(service),
                      );
                    },
                  ),
                ),
                Container(
                  padding: EdgeInsets.fromLTRB(
                    context.sc(20),
                    context.sc(16),
                    context.sc(20),
                    context.sc(24),
                  ),
                  decoration: const BoxDecoration(
                    border: Border(top: BorderSide(color: AppColors.border)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            'Total',
                            style: AppTextStyle.font16TextPrimarySemiBold
                                .scaled(context),
                          ),
                          const Spacer(),
                          Text(
                            '\$$total',
                            style: AppTextStyle.font16TextPrimarySemiBold
                                .scaled(context),
                          ),
                        ],
                      ),
                      SizedBox(height: context.sc(16)),
                      SizedBox(
                        height: context.sc(52),
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () => _checkout(context),
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: AppColors.textOnPrimary,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                context.sc(12),
                              ),
                            ),
                          ),
                          child: Text(
                            'Checkout',
                            style: AppTextStyle.font14TextPrimaryMedium
                                .scaled(context)
                                .copyWith(color: AppColors.textOnPrimary),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _CartHeader extends StatelessWidget {
  const _CartHeader({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        context.sc(12),
        context.sc(12),
        context.sc(20),
        context.sc(8),
      ),
      child: Row(
        children: [
          Semantics(
            button: true,
            label: 'Back',
            excludeSemantics: true,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onBack,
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
              'My Cart',
              textAlign: TextAlign.center,
              maxLines: 1,
              style: AppTextStyle.font16TextPrimarySemiBold.scaled(context),
            ),
          ),
          SizedBox(width: context.sc(40)),
        ],
      ),
    );
  }
}

class _CartItemTile extends StatelessWidget {
  const _CartItemTile({
    required this.service,
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
  });

  final ServiceModel service;
  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.sc(12)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(context.sc(16)),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(context.sc(12)),
            child: Image.asset(
              service.imagePath,
              width: context.sc(64),
              height: context.sc(64),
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
                  service.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.font14TextPrimarySemiBold.scaled(context),
                ),
                SizedBox(height: context.sc(4)),
                Text(
                  '\$${service.price * quantity}',
                  style: AppTextStyle.font14TextPrimaryMedium.scaled(context),
                ),
              ],
            ),
          ),
          Column(
            children: [
              Semantics(
                button: true,
                label: 'Remove ${service.title}',
                excludeSemantics: true,
                child: GestureDetector(
                  onTap: onRemove,
                  child: Icon(
                    Icons.delete_outline_rounded,
                    size: context.sc(20),
                    color: AppColors.error,
                  ),
                ),
              ),
              SizedBox(height: context.sc(8)),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _QuantityButton(
                    icon: Icons.remove_rounded,
                    onTap: onDecrement,
                  ),
                  SizedBox(width: context.sc(8)),
                  Text(
                    '$quantity',
                    style: AppTextStyle.font14TextPrimarySemiBold.scaled(
                      context,
                    ),
                  ),
                  SizedBox(width: context.sc(8)),
                  _QuantityButton(icon: Icons.add_rounded, onTap: onIncrement),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  const _QuantityButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: context.sc(28),
          height: context.sc(28),
          decoration: BoxDecoration(
            color: AppColors.primaryLight,
            borderRadius: BorderRadius.circular(context.sc(8)),
          ),
          child: Icon(icon, size: context.sc(16), color: AppColors.primaryDark),
        ),
      ),
    );
  }
}
