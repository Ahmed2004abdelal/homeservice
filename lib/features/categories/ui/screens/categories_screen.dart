import 'package:homeservice/core/helper/responsive.dart';
import 'package:homeservice/core/theme/app_colors.dart';
import 'package:homeservice/core/theme/app_text_style.dart';
import 'package:homeservice/features/home/data/models/category_model.dart';
import 'package:material_ui/material_ui.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({
    super.key,
    required this.categories,
    this.searchQuery = '',
  });

  final List<CategoryModel> categories;
  final String searchQuery;

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _query = widget.searchQuery;
    _searchController.text = widget.searchQuery;
  }

  @override
  void didUpdateWidget(CategoriesScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.searchQuery != widget.searchQuery) {
      _query = widget.searchQuery;
      _searchController.text = widget.searchQuery;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<CategoryModel> get _filteredCategories {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return widget.categories;
    return widget.categories
        .where((category) => category.name.toLowerCase().contains(query))
        .toList();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }

  @override
  Widget build(BuildContext context) {
    final categories = _filteredCategories;

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          context.sc(20),
          context.sc(21),
          context.sc(20),
          context.sc(30),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Categories',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.font24TextPrimaryBold.scaled(context),
            ),
            SizedBox(height: context.sc(8)),
            Text(
              'Find the service you need',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.font14TextSecondaryRegular.scaled(context),
            ),
            SizedBox(height: context.sc(21)),
            _CategorySearchBar(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value),
            ),
            SizedBox(height: context.sc(24)),
            if (categories.isEmpty)
              const _EmptyCategories()
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: context.sc(16),
                  crossAxisSpacing: context.sc(16),
                  mainAxisExtent: context.sc(152),
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return _CategoryCard(
                    category: category,
                    onTap: () => _showMessage(
                      '${category.name} services are coming soon.',
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _CategorySearchBar extends StatelessWidget {
  const _CategorySearchBar({required this.controller, required this.onChanged});

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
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
              controller: controller,
              textInputAction: TextInputAction.search,
              onChanged: onChanged,
              cursorColor: AppColors.primary,
              style: AppTextStyle.font14TextPrimaryRegular.scaled(context),
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                hintText: 'Search categories',
                hintStyle: AppTextStyle.font14TextSecondaryRegular.scaled(
                  context,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category, required this.onTap});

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
        child: Container(
          padding: EdgeInsets.all(context.sc(12)),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(context.sc(16)),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: context.sc(64),
                child: Image.asset(
                  category.imagePath,
                  fit: BoxFit.contain,
                  filterQuality: FilterQuality.medium,
                ),
              ),
              SizedBox(height: context.sc(12)),
              SizedBox(
                height: context.sc(21),
                child: Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      category.name,
                      maxLines: 1,
                      style: AppTextStyle.font14TextPrimarySemiBold.scaled(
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

class _EmptyCategories extends StatelessWidget {
  const _EmptyCategories();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.sc(48)),
      child: Column(
        children: [
          Icon(
            Icons.search_off_rounded,
            size: context.sc(48),
            color: AppColors.primary,
          ),
          SizedBox(height: context.sc(16)),
          Text(
            'No categories found',
            textAlign: TextAlign.center,
            style: AppTextStyle.font16TextPrimarySemiBold.scaled(context),
          ),
          SizedBox(height: context.sc(8)),
          Text(
            'Try a different search.',
            textAlign: TextAlign.center,
            style: AppTextStyle.font14TextSecondaryRegular.scaled(context),
          ),
        ],
      ),
    );
  }
}
