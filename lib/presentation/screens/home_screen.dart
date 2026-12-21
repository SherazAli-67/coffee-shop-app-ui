import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../constants/number_constant.dart';
import '../../constants/string_const.dart';
import '../../core/app_colors.dart';
import '../../core/app_data.dart';
import '../../core/app_textstyles.dart';
import '../../core/asset_res.dart';
import '../../routing/router.dart';
import '../providers/home_provider.dart';
import '../providers/shop_provider.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final home = context.watch<HomeProvider>();
    final shop = context.watch<ShopProvider>();
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: Padding(
              padding: .fromLTRB(
                NumberConstant.horizontalPadding,
                NumberConstant.categoryTopGap,
                NumberConstant.horizontalPadding,
                0,
              ),
              child: Column(
                spacing: NumberConstant.productGridTopGap,
                children: [
                  _buildCategories(home),
                  Expanded(child: _buildProductGrid(context, home, shop)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return SizedBox(
      height: NumberConstant.headerHeight + NumberConstant.searchBarHeight / 2,
      child: Stack(
        clipBehavior: .none,
        children: [
          Container(
            height: NumberConstant.headerHeight,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: .topRight,
                end: .bottomLeft,
                colors: [AppColors.headerStartColor, AppColors.headerEndColor],
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: .fromLTRB(
                  NumberConstant.horizontalPadding,
                  20,
                  NumberConstant.horizontalPadding,
                  0,
                ),
                child: Row(
                  crossAxisAlignment: .center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        spacing: NumberConstant.locationGap,
                        children: [
                          Text(
                            StringConst.locationLabel,
                            style: AppTextStyles.locationLabel,
                          ),
                          Row(
                            spacing: NumberConstant.locationGap,
                            children: [
                              Text(
                                StringConst.locationValue,
                                style: AppTextStyles.locationValue,
                              ),
                              SvgPicture.asset(
                                AssetRes.icArrowDown,
                                colorFilter: .mode(
                                  AppColors.locationValueColor,
                                  .srcIn,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    ClipRRect(
                      borderRadius: .circular(NumberConstant.avatarRadius),
                      child: Image.asset(
                        AssetRes.avatar,
                        width: NumberConstant.avatarSize,
                        height: NumberConstant.avatarSize,
                        fit: .cover,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: NumberConstant.searchHorizontalInset,
            right: NumberConstant.searchHorizontalInset,
            bottom: 0,
            child: _buildSearchBar(context),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    final home = context.read<HomeProvider>();
    return Container(
      height: NumberConstant.searchBarHeight,
      padding: .only(left: 16, right: 4),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: .circular(NumberConstant.searchBarRadius),
      ),
      child: Row(
        spacing: 8,
        children: [
          SvgPicture.asset(
            AssetRes.icSearch,
            colorFilter: .mode(AppColors.searchHintColor, .srcIn),
          ),
          Expanded(
            child: TextField(
              onChanged: home.updateQuery,
              style: AppTextStyles.searchHint.copyWith(
                color: AppColors.productTitleColor,
              ),
              decoration: const InputDecoration(
                hintText: StringConst.searchHint,
                hintStyle: AppTextStyles.searchHint,
                border: .none,
                isDense: true,
              ),
            ),
          ),
          Material(
            color: AppColors.accentBrownColor,
            borderRadius: .circular(NumberConstant.filterButtonRadius),
            child: InkWell(
              onTap: () => home.selectCategory(AppData.categories.first.id),
              borderRadius: .circular(NumberConstant.filterButtonRadius),
              child: Padding(
                padding: .all(NumberConstant.filterIconPadding),
                child: SvgPicture.asset(
                  AssetRes.icFilter,
                  colorFilter: .mode(AppColors.whiteColor, .srcIn),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategories(HomeProvider home) {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: .horizontal,
        itemCount: AppData.categories.length,
        separatorBuilder: (_, _) =>
            const SizedBox(width: NumberConstant.categoryChipGap),
        itemBuilder: (context, index) {
          final category = AppData.categories[index];
          final selected = category.id == home.selectedCategoryId;
          return GestureDetector(
            onTap: () => home.selectCategory(category.id),
            child: AnimatedContainer(
              duration: MediaQuery.disableAnimationsOf(context)
                  ? Duration.zero
                  : const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              padding: .symmetric(
                horizontal: NumberConstant.categoryChipHorizontalPadding,
                vertical: NumberConstant.categoryChipVerticalPadding,
              ),
              decoration: BoxDecoration(
                color: selected
                    ? AppColors.accentBrownColor
                    : AppColors.whiteColor,
                borderRadius: .circular(NumberConstant.categoryChipRadius),
              ),
              child: Text(
                category.label,
                style: selected
                    ? AppTextStyles.categorySelected
                    : AppTextStyles.categoryUnselected,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductGrid(
    BuildContext context,
    HomeProvider home,
    ShopProvider shop,
  ) {
    final products = home.visibleProducts;
    if (products.isEmpty) {
      return Center(
        child: Text(StringConst.searchHint, style: AppTextStyles.emptyState),
      );
    }
    return GridView.builder(
      padding: .only(bottom: 16),
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio:
            NumberConstant.productCardWidth / NumberConstant.productCardHeight,
      ),
      itemBuilder: (context, index) {
        final product = products[index];
        final reduceMotion = MediaQuery.disableAnimationsOf(context);
        return TweenAnimationBuilder<double>(
          tween: Tween(begin: reduceMotion ? 1 : 0, end: 1),
          duration: reduceMotion
              ? Duration.zero
              : Duration(milliseconds: 280 + (index * 70)),
          curve: Curves.easeOut,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(0, 16 * (1 - value)),
                child: child,
              ),
            );
          },
          child: ProductCard(
            product: product,
            wide: index.isOdd,
            onTap: () => context.goNamed(
              AppRouter.detailName,
              pathParameters: {'id': product.id},
            ),
            onAdd: () {
              shop.addToCart(product);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(StringConst.addedToCart),
                  behavior: .floating,
                  margin: .fromLTRB(16, 0, 16, 16),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
