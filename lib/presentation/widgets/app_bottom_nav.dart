import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../constants/number_constant.dart';
import '../../constants/string_const.dart';
import '../../core/app_colors.dart';
import '../../core/asset_res.dart';

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: NumberConstant.bottomNavHeight,
      padding: .symmetric(horizontal: NumberConstant.horizontalPadding),
      decoration: const BoxDecoration(
        color: AppColors.whiteColor,
        boxShadow: [
          BoxShadow(
            color: AppColors.navShadowColor,
            offset: Offset(0, -10),
            blurRadius: 12,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          _NavItem(
            asset: AssetRes.icHome,
            label: StringConst.homeTab,
            selected: currentIndex == 0,
            onTap: () => onTap(0),
          ),
          _NavItem(
            asset: AssetRes.icFavorite,
            label: StringConst.favoriteTab,
            selected: currentIndex == 1,
            onTap: () => onTap(1),
          ),
          _NavItem(
            asset: AssetRes.icBag,
            label: StringConst.cartTab,
            selected: currentIndex == 2,
            onTap: () => onTap(2),
          ),
          _NavItem(
            asset: AssetRes.icBell,
            label: StringConst.notificationsTab,
            selected: currentIndex == 3,
            onTap: () => onTap(3),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.asset,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String asset;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      selected: selected,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: .all(NumberConstant.iconTapPadding),
          child: SvgPicture.asset(
            asset,
            colorFilter: .mode(
              selected
                  ? AppColors.primaryOrangeColor
                  : AppColors.inactiveIconColor,
              .srcIn,
            ),
          ),
        ),
      ),
    );
  }
}
