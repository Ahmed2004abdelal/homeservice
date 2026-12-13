import 'package:homeservice/core/helper/responsive.dart';
import 'package:material_ui/material_ui.dart';
import 'package:homeservice/core/routing/app_routing.dart';
import 'package:homeservice/core/routing/routs.dart';
import 'package:homeservice/core/theme/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      builder: Responsive.clampTextScale,
      title: 'Flutter Demo',
      theme: ThemeData(
        fontFamily: 'Lexend',
        colorScheme: .fromSeed(seedColor: AppColors.primary),
      ),
      initialRoute: Routes.onboarding,
      onGenerateRoute: AppRouting.getRouting,
    );
  }
}
