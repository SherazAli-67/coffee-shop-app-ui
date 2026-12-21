import 'package:coffee_shop_app/constants/number_constant.dart';
import 'package:coffee_shop_app/constants/string_const.dart';
import 'package:coffee_shop_app/core/app_colors.dart';
import 'package:coffee_shop_app/core/app_textstyles.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('design tokens match Figma coffee shop values', () {
    expect(NumberConstant.horizontalPadding, 20);
    expect(NumberConstant.designWidth, 375);
    expect(AppColors.primaryOrangeColor.toARGB32(), 0xFFE27D19);
    expect(AppColors.onboardingBackgroundColor.toARGB32(), 0xFF38241D);
    expect(AppTextStyles.onboardingTitle.fontFamily, AppTextStyles.sora);
    expect(AppTextStyles.onboardingBody.fontFamily, AppTextStyles.roboto);
    expect(StringConst.onboardingTitle, 'Time for a coffee break....');
    expect(StringConst.locationValue, 'West, Balurghat');
  });
}
