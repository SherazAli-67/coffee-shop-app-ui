import 'package:material_ui/material_ui.dart';

import '../constants/number_constant.dart';
import 'app_colors.dart';

class AppTextStyles {
  static const sora = 'Sora';
  static const roboto = 'Roboto';

  static const title = TextStyle(
    color: AppColors.blackColor,
    fontFamily: sora,
    fontSize: 24,
    fontWeight: .w600,
  );
  static const onboardingTitle = TextStyle(
    color: AppColors.whiteColor,
    fontFamily: sora,
    fontSize: NumberConstant.onboardingTitleSize,
    fontWeight: .w600,
  );
  static const onboardingBody = TextStyle(
    color: AppColors.whiteColor,
    fontFamily: roboto,
    fontSize: NumberConstant.onboardingBodySize,
    fontWeight: .w300,
  );
  static const primaryButton = TextStyle(
    color: AppColors.whiteColor,
    fontFamily: sora,
    fontSize: NumberConstant.primaryButtonFontSize,
    fontWeight: .w600,
  );
  static const locationLabel = TextStyle(
    color: AppColors.locationLabelColor,
    fontFamily: sora,
    fontSize: NumberConstant.locationLabelSize,
    fontWeight: .w400,
    letterSpacing: 0.12,
  );
  static const locationValue = TextStyle(
    color: AppColors.locationValueColor,
    fontFamily: sora,
    fontSize: NumberConstant.locationValueSize,
    fontWeight: .w600,
  );
  static const searchHint = TextStyle(
    color: AppColors.searchHintColor,
    fontFamily: sora,
    fontSize: NumberConstant.categoryFontSize,
    fontWeight: .w400,
  );
  static const categorySelected = TextStyle(
    color: AppColors.whiteColor,
    fontFamily: sora,
    fontSize: NumberConstant.categoryFontSize,
    fontWeight: .w600,
  );
  static const categoryUnselected = TextStyle(
    color: AppColors.categoryTextColor,
    fontFamily: sora,
    fontSize: NumberConstant.categoryFontSize,
    fontWeight: .w400,
  );
  static const productTitle = TextStyle(
    color: AppColors.productTitleColor,
    fontFamily: sora,
    fontSize: NumberConstant.productTitleSize,
    fontWeight: .w600,
  );
  static const productSubtitle = TextStyle(
    color: AppColors.subtitleColor,
    fontFamily: sora,
    fontSize: NumberConstant.productSubtitleSize,
    fontWeight: .w400,
  );
  static const productPrice = TextStyle(
    color: AppColors.priceColor,
    fontFamily: sora,
    fontSize: NumberConstant.productPriceSize,
    fontWeight: .w600,
  );
  static const ratingBadge = TextStyle(
    color: AppColors.whiteColor,
    fontFamily: sora,
    fontSize: NumberConstant.ratingBadgeFontSize,
    fontWeight: .w600,
  );
  static const detailTitle = TextStyle(
    color: AppColors.blackColor,
    fontFamily: sora,
    fontSize: NumberConstant.detailTitleSize,
    fontWeight: .w600,
  );
  static const detailSubtitle = TextStyle(
    color: AppColors.blackColor,
    fontFamily: sora,
    fontSize: NumberConstant.productSubtitleSize,
    fontWeight: .w400,
  );
  static const detailRating = TextStyle(
    color: AppColors.productTitleColor,
    fontFamily: sora,
    fontSize: NumberConstant.detailRatingSize,
    fontWeight: .w600,
  );
  static const detailRatingCount = TextStyle(
    color: AppColors.ratingCountColor,
    fontFamily: sora,
    fontSize: NumberConstant.detailRatingCountSize,
    fontWeight: .w400,
  );
  static const sectionTitle = TextStyle(
    color: AppColors.blackColor,
    fontFamily: sora,
    fontSize: NumberConstant.sectionTitleSize,
    fontWeight: .w600,
  );
  static const detailBody = TextStyle(
    color: AppColors.blackColor,
    fontFamily: sora,
    fontSize: NumberConstant.detailBodySize,
    fontWeight: .w300,
    height: NumberConstant.detailBodyHeight,
  );
  static const readMore = TextStyle(
    color: AppColors.blackColor,
    fontFamily: sora,
    fontSize: NumberConstant.sectionTitleSize,
    fontWeight: .w600,
    height: NumberConstant.detailBodyHeight,
  );
  static const sizeLabel = TextStyle(
    color: AppColors.productTitleColor,
    fontFamily: sora,
    fontSize: NumberConstant.detailBodySize,
    fontWeight: .w400,
    height: NumberConstant.detailBodyHeight,
  );
  static const sizeLabelSelected = TextStyle(
    color: AppColors.primaryOrangeColor,
    fontFamily: sora,
    fontSize: NumberConstant.detailBodySize,
    fontWeight: .w400,
    height: NumberConstant.detailBodyHeight,
  );
  static const priceLabel = TextStyle(
    color: AppColors.subtitleColor,
    fontFamily: sora,
    fontSize: NumberConstant.categoryFontSize,
    fontWeight: .w400,
  );
  static const detailPrice = TextStyle(
    color: AppColors.primaryOrangeColor,
    fontFamily: sora,
    fontSize: NumberConstant.productPriceSize,
    fontWeight: .w600,
  );
  static const tabTitle = TextStyle(
    color: AppColors.productTitleColor,
    fontFamily: sora,
    fontSize: NumberConstant.detailTitleSize,
    fontWeight: .w600,
  );
  static const emptyState = TextStyle(
    color: AppColors.subtitleColor,
    fontFamily: sora,
    fontSize: NumberConstant.categoryFontSize,
    fontWeight: .w400,
  );
}
