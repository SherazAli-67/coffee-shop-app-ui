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

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(_fade);
    _controller.forward();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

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
            child: FadeTransition(
              opacity: _fade,
              child: SlideTransition(
                position: _slide,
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
            ),
          ),
        ],
      ),
    );
  }
}
