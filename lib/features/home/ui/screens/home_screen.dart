import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homeservice/core/theme/app_colors.dart';
import 'package:homeservice/core/utils/models/bottom_nav_bar_model.dart';
import 'package:homeservice/core/widgets/custom_bottom_nav_bar.dart';
import 'package:homeservice/features/home/logic/home_cubit.dart';
import 'package:homeservice/features/home/logic/home_state.dart';
import 'package:homeservice/features/bookings/ui/screens/bookings_screen.dart';
import 'package:homeservice/features/categories/ui/screens/categories_screen.dart';
import 'package:homeservice/features/home/ui/widgets/home_tab.dart';
import 'package:homeservice/features/messages/ui/screens/messages_screen.dart';
import 'package:homeservice/features/profile/ui/screens/profile_screen.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<BottomNavBarModel> _navItems = [
    BottomNavBarModel(label: 'Home', icon: Icons.home_outlined),
    BottomNavBarModel(label: 'Categories', icon: Icons.grid_view_rounded),
    BottomNavBarModel(label: 'Bookings', icon: Icons.assignment_outlined),
    BottomNavBarModel(
      label: 'Message',
      icon: Icons.chat_bubble_outline_rounded,
    ),
    BottomNavBarModel(label: 'Profile', icon: Icons.person_outline_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          final tabs = <Widget>[
            HomeTab(
              categories: state.categories,
              services: state.bestServices,
              cartCount: state.cartCount,
            ),
            CategoriesScreen(
              categories: state.categories,
              searchQuery: state.categoryQuery,
            ),
            const BookingsScreen(),
            const MessagesScreen(),
            const ProfileScreen(),
          ];

          return Scaffold(
            backgroundColor: AppColors.surface,
            body: IndexedStack(index: state.selectedTabIndex, children: tabs),
            bottomNavigationBar: CustomBottomNavBar(
              items: _navItems,
              selectedIndex: state.selectedTabIndex,
              onTap: context.read<HomeCubit>().selectTab,
            ),
          );
        },
      ),
    );
  }
}
