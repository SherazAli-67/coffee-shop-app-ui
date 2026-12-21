import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../constants/number_constant.dart';
import '../../core/app_colors.dart';
import '../../core/app_textstyles.dart';
import '../../core/asset_res.dart';
import '../../core/models/product_model.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    required this.onAdd,
    this.wide = false,
  });

  final ProductModel product;
  final VoidCallback onTap;
  final VoidCallback onAdd;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: wide
            ? NumberConstant.productCardWideWidth
            : NumberConstant.productCardWidth,
        height: NumberConstant.productCardHeight,
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: .circular(NumberConstant.productCardRadius),
        ),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Expanded(
              child: Padding(
                padding: .all(NumberConstant.productImageInset),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: .circular(
                        NumberConstant.productImageRadius,
                      ),
                      child: SizedBox.expand(
                        child: Image.asset(product.image, fit: .cover),
                      ),
                    ),
                    Container(
                      padding: .symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.ratingOverlayColor,
                        borderRadius: .only(
                          topLeft: .circular(NumberConstant.productCardRadius),
                          bottomRight: .circular(
                            NumberConstant.productCardRadius,
                          ),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: .min,
                        spacing: 2,
                        children: [
                          SvgPicture.asset(
                            AssetRes.icStar,
                            colorFilter: .mode(
                              AppColors.primaryOrangeColor,
                              .srcIn,
                            ),
                          ),
                          Text(
                            product.formattedRating,
                            style: AppTextStyles.ratingBadge,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: .fromLTRB(12, 12, 12, 0),
              child: Column(
                crossAxisAlignment: .start,
                spacing: NumberConstant.productCopyGap,
                children: [
                  Text(
                    product.name,
                    style: AppTextStyles.productTitle,
                    maxLines: 1,
                    overflow: .ellipsis,
                  ),
                  Text(
                    product.subtitle,
                    style: AppTextStyles.productSubtitle,
                    maxLines: 1,
                    overflow: .ellipsis,
                  ),
                ],
              ),
            ),
            Padding(
              padding: .fromLTRB(12, 0, 8, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      product.formattedPrice,
                      style: AppTextStyles.productPrice,
                    ),
                  ),
                  Material(
                    color: AppColors.accentBrownColor,
                    borderRadius: .circular(NumberConstant.plusButtonRadius),
                    child: InkWell(
                      onTap: onAdd,
                      borderRadius: .circular(NumberConstant.plusButtonRadius),
                      child: Padding(
                        padding: .all(NumberConstant.plusButtonPadding),
                        child: SvgPicture.asset(
                          AssetRes.icPlus,
                          colorFilter: .mode(AppColors.whiteColor, .srcIn),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
