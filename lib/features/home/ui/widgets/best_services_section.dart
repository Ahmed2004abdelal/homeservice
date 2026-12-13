import 'package:homeservice/core/helper/responsive.dart';
import 'package:homeservice/features/home/data/models/service_model.dart';
import 'package:homeservice/features/home/ui/widgets/service_card.dart';
import 'package:material_ui/material_ui.dart';

class BestServicesSection extends StatelessWidget {
  const BestServicesSection({
    super.key,
    required this.services,
    required this.onAdd,
    this.onServiceTap,
  });

  final List<ServiceModel> services;
  final ValueChanged<ServiceModel> onAdd;
  final ValueChanged<ServiceModel>? onServiceTap;

  @override
  Widget build(BuildContext context) {
    if (services.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.sc(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var index = 0; index < services.length; index++) ...[
            if (index > 0) SizedBox(height: context.sc(26)),
            ServiceCard(
              service: services[index],
              onAdd: onAdd,
              onTap: onServiceTap == null
                  ? null
                  : () => onServiceTap!(services[index]),
            ),
          ],
        ],
      ),
    );
  }
}
