import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homeservice/core/helper/responsive.dart';
import 'package:homeservice/features/home/data/models/category_model.dart';
import 'package:homeservice/features/home/data/models/service_model.dart';
import 'package:homeservice/features/cart/ui/screens/cart_screen.dart';
import 'package:homeservice/features/home/logic/home_cubit.dart';
import 'package:homeservice/features/home/ui/screens/service_details_screen.dart';
import 'package:homeservice/features/home/ui/widgets/best_services_section.dart';
import 'package:homeservice/features/home/ui/widgets/category_section.dart';
import 'package:homeservice/features/home/ui/widgets/home_header.dart';
import 'package:homeservice/features/home/ui/widgets/home_search_bar.dart';
import 'package:homeservice/features/home/ui/widgets/section_header.dart';
import 'package:material_ui/material_ui.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({
    super.key,
    required this.categories,
    required this.services,
    required this.cartCount,
  });

  final List<CategoryModel> categories;
  final List<ServiceModel> services;
  final int cartCount;

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }

  void _addToCart(BuildContext context, ServiceModel service) {
    context.read<HomeCubit>().addToCart(service);
    _showMessage(context, '${service.title} added to cart.');
  }

  void _openCart(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BlocProvider<HomeCubit>.value(
          value: context.read<HomeCubit>(),
          child: const CartScreen(),
        ),
      ),
    );
  }

  void _openServiceDetails(BuildContext context, ServiceModel service) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BlocProvider<HomeCubit>.value(
          value: context.read<HomeCubit>(),
          child: ServiceDetailsScreen(service: service),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: context.sc(30)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                context.sc(20),
                context.sc(21),
                context.sc(20),
                0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  HomeHeader(
                    cartCount: cartCount,
                    onCartTap: () => _openCart(context),
                  ),
                  SizedBox(height: context.sc(21)),
                  HomeSearchBar(
                    onFilterTap: () =>
                        _showMessage(context, 'Filters are coming soon.'),
                    onSubmitted: (query) {
                      final value = query.trim();
                      if (value.isEmpty) return;
                      context.read<HomeCubit>().searchCategory(value);
                    },
                  ),
                  SizedBox(height: context.sc(21)),
                  SectionHeader(
                    title: 'All Categories',
                    onSeeAll: () => context.read<HomeCubit>().selectTab(1),
                  ),
                  SizedBox(height: context.sc(32)),
                  CategorySection(
                    categories: categories,
                    onCategoryTap: (category) =>
                        context.read<HomeCubit>().searchCategory(category.name),
                  ),
                  SizedBox(height: context.sc(28)),
                  SectionHeader(
                    title: 'Best Services',
                    onSeeAll: () =>
                        _showMessage(context, 'All services are coming soon.'),
                  ),
                ],
              ),
            ),
            SizedBox(height: context.sc(19)),
            BestServicesSection(
              services: services,
              onAdd: (service) => _addToCart(context, service),
              onServiceTap: (service) => _openServiceDetails(context, service),
            ),
          ],
        ),
      ),
    );
  }
}
