import 'package:homeservice/core/helper/responsive.dart';
import 'package:homeservice/core/theme/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, required this.onSeeAll});

  final String title;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: context.sc(24),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.font16TextPrimarySemiBold.scaled(context),
            ),
          ),
          SizedBox(width: context.sc(8)),
          Semantics(
            button: true,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onSeeAll,
              child: Text(
                'See All',
                style: AppTextStyle.font13PrimaryMedium.scaled(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
