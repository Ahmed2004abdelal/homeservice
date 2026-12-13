import 'package:homeservice/core/helper/responsive.dart';
import 'package:homeservice/core/theme/app_text_style.dart';
import 'package:homeservice/features/home/data/models/category_model.dart';
import 'package:material_ui/material_ui.dart';

class CategorySection extends StatelessWidget {
  const CategorySection({
    super.key,
    required this.categories,
    required this.onCategoryTap,
  });

  final List<CategoryModel> categories;
  final ValueChanged<CategoryModel> onCategoryTap;

  @override
  Widget build(BuildContext context) {
    final firstRow = categories.take(4).toList();
    final secondRow = categories.skip(4).take(4).toList();

    return Column(
      children: [
        _CategoryRow(items: firstRow, onCategoryTap: onCategoryTap),
        if (secondRow.isNotEmpty) ...[
          SizedBox(height: context.sc(26)),
          _CategoryRow(items: secondRow, onCategoryTap: onCategoryTap),
        ],
      ],
    );
  }
}

class _CategoryRow extends StatelessWidget {
  const _CategoryRow({required this.items, required this.onCategoryTap});

  final List<CategoryModel> items;
  final ValueChanged<CategoryModel> onCategoryTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final category in items)
          SizedBox(
            width: context.sc(76),
            child: _CategoryItem(
              category: category,
              onTap: () => onCategoryTap(category),
            ),
          ),
      ],
    );
  }
}

class _CategoryItem extends StatelessWidget {
  const _CategoryItem({required this.category, required this.onTap});

  final CategoryModel category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '${category.name} category',
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: context.sc(76),
              height: context.sc(50),
              child: Image.asset(
                category.imagePath,
                fit: BoxFit.fill,
                filterQuality: FilterQuality.medium,
              ),
            ),
            SizedBox(height: context.sc(18)),
            SizedBox(
              width: context.sc(76),
              height: context.sc(18),
              child: Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    category.name,
                    maxLines: 1,
                    style: AppTextStyle.font11TextPrimaryRegular.scaled(
                      context,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
