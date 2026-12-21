import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../constants/number_constant.dart';
import '../../constants/string_const.dart';
import '../../core/app_colors.dart';
import '../../core/app_textstyles.dart';
import '../../core/asset_res.dart';
import '../../routing/router.dart';
import '../widgets/primary_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onboardingBackgroundColor,
      body: Column(
        children: [
          Expanded(
            child: SizedBox(
              width: double.infinity,
              child: Image.asset(
                AssetRes.onboardingHero,
                fit: .cover,
                alignment: .topCenter,
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: .fromLTRB(
                NumberConstant.horizontalPadding,
                0,
                NumberConstant.horizontalPadding,
                24,
              ),
              child: Column(
                spacing: NumberConstant.onboardingCopyGap,
                children: [
                  Column(
                    crossAxisAlignment: .start,
                    spacing: NumberConstant.onboardingCopyGap,
                    children: [
                      Text(
                        StringConst.onboardingTitle,
                        style: AppTextStyles.onboardingTitle,
                      ),
                      Text(
                        StringConst.onboardingBody,
                        style: AppTextStyles.onboardingBody,
                      ),
                    ],
                  ),
                  SvgPicture.asset(AssetRes.onboardingPager),
                  PrimaryButton(
                    label: StringConst.getStarted,
                    onPressed: () => context.goNamed(AppRouter.homeName),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
