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
import '../../core/models/product_model.dart';
import '../../routing/router.dart';
import '../providers/detail_provider.dart';
import '../providers/shop_provider.dart';
import '../widgets/primary_button.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context) {
    final product = AppData.productById(productId) ?? AppData.products.first;
    final detail = context.watch<DetailProvider>();
    final shop = context.watch<ShopProvider>();
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: .zero,
              children: [
                _buildHero(context, product, shop),
                TweenAnimationBuilder<double>(
                  tween: Tween(
                    begin: MediaQuery.disableAnimationsOf(context) ? 1 : 0,
                    end: 1,
                  ),
                  duration: MediaQuery.disableAnimationsOf(context)
                      ? Duration.zero
                      : const Duration(milliseconds: 360),
                  curve: Curves.easeOut,
                  builder: (context, value, child) {
                    return Opacity(
                      opacity: value,
                      child: Transform.translate(
                        offset: Offset(0, 12 * (1 - value)),
                        child: child,
                      ),
                    );
                  },
                  child: Padding(
                    padding: .fromLTRB(
                      NumberConstant.horizontalPadding,
                      12,
                      NumberConstant.horizontalPadding,
                      8,
                    ),
                    child: Column(
                      crossAxisAlignment: .start,
                      spacing: NumberConstant.detailSectionGap,
                      children: [
                        _buildTitleRow(product),
                        const Divider(color: AppColors.dividerColor, height: 1),
                        _buildDescription(context, detail),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: .symmetric(horizontal: NumberConstant.horizontalPadding),
            child: _buildSizes(context, detail),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: .fromLTRB(
                NumberConstant.horizontalPadding,
                8,
                NumberConstant.horizontalPadding,
                16,
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: .start,
                    spacing: 8,
                    children: [
                      Text(
                        StringConst.priceLabel,
                        style: AppTextStyles.priceLabel,
                      ),
                      Text(
                        product.formattedPrice,
                        style: AppTextStyles.detailPrice,
                      ),
                    ],
                  ),
                  const Spacer(),
                  PrimaryButton(
                    label: StringConst.buyNow,
                    width: NumberConstant.buyNowWidth,
                    onPressed: () {
                      shop.addToCart(product, size: detail.selectedSize);
                      context.goNamed(AppRouter.cartName);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHero(
    BuildContext context,
    ProductModel product,
    ShopProvider shop,
  ) {
    final favorite = shop.isFavorite(product.id);
    return SizedBox(
      height: NumberConstant.detailHeroSize,
      child: Stack(
        fit: .expand,
        children: [
          Image.asset(
            product.id == '1' ? AssetRes.detailHero : product.image,
            fit: .cover,
          ),
          SafeArea(
            child: Padding(
              padding: .fromLTRB(
                NumberConstant.horizontalPadding,
                20,
                NumberConstant.horizontalPadding,
                0,
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.goNamed(AppRouter.homeName);
                      }
                    },
                    child: Padding(
                      padding: .all(NumberConstant.iconTapPadding),
                      child: RotatedBox(
                        quarterTurns: 1,
                        child: SvgPicture.asset(
                          AssetRes.icArrowLeft,
                          colorFilter: .mode(
                            AppColors.productTitleColor,
                            .srcIn,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => shop.toggleFavorite(product.id),
                    child: Padding(
                      padding: .all(NumberConstant.iconTapPadding),
                      child: SvgPicture.asset(
                        favorite ? AssetRes.icFavorite : AssetRes.icHeart,
                        colorFilter: .mode(
                          favorite
                              ? AppColors.primaryOrangeColor
                              : AppColors.productTitleColor,
                          .srcIn,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitleRow(ProductModel product) {
    return Row(
      crossAxisAlignment: .start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            spacing: NumberConstant.detailSubtitleGap,
            children: [
              Text(product.detailName, style: AppTextStyles.detailTitle),
              Text(product.subtitle, style: AppTextStyles.detailSubtitle),
            ],
          ),
        ),
        Row(
          spacing: 4.8,
          children: [
            SvgPicture.asset(AssetRes.icStar),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '${product.formattedRating} ',
                    style: AppTextStyles.detailRating,
                  ),
                  TextSpan(
                    text: '(${_formatCount(product.reviewCount)})',
                    style: AppTextStyles.detailRatingCount,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDescription(BuildContext context, DetailProvider detail) {
    return Column(
      crossAxisAlignment: .start,
      spacing: NumberConstant.detailSectionGap,
      children: [
        Text(StringConst.descriptionTitle, style: AppTextStyles.sectionTitle),
        GestureDetector(
          onTap: detail.toggleDescription,
          child: AnimatedSize(
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            alignment: .topLeft,
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: detail.descriptionExpanded
                        ? StringConst.descriptionFull
                        : StringConst.descriptionBody,
                    style: AppTextStyles.detailBody,
                  ),
                  TextSpan(
                    text: detail.descriptionExpanded
                        ? StringConst.readLess
                        : StringConst.readMore,
                    style: AppTextStyles.readMore,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSizes(BuildContext context, DetailProvider detail) {
    const sizes = [
      StringConst.sizeSmall,
      StringConst.sizeMedium,
      StringConst.sizeLarge,
    ];
    return Column(
      crossAxisAlignment: .start,
      spacing: NumberConstant.detailSectionGap,
      children: [
        Text(StringConst.sizeTitle, style: AppTextStyles.sectionTitle),
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            for (final size in sizes)
              GestureDetector(
                onTap: () => detail.selectSize(size),
                child: AnimatedContainer(
                  duration: MediaQuery.disableAnimationsOf(context)
                      ? Duration.zero
                      : const Duration(milliseconds: 180),
                  curve: Curves.easeOut,
                  width: NumberConstant.sizeChipWidth,
                  height: NumberConstant.sizeChipHeight,
                  alignment: .center,
                  decoration: BoxDecoration(
                    color: detail.selectedSize == size
                        ? AppColors.selectedSizeBackgroundColor
                        : AppColors.whiteColor,
                    borderRadius: .circular(NumberConstant.sizeChipRadius),
                    border: .all(
                      color: detail.selectedSize == size
                          ? AppColors.primaryOrangeColor
                          : AppColors.sizeBorderColor,
                    ),
                  ),
                  child: Text(
                    size,
                    style: detail.selectedSize == size
                        ? AppTextStyles.sizeLabelSelected
                        : AppTextStyles.sizeLabel,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }

  String _formatCount(int value) {
    final raw = value.toString();
    if (raw.length <= 3) return raw;
    return '${raw.substring(0, raw.length - 3)},${raw.substring(raw.length - 3)}';
  }
}
