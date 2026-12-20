import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../constants/number_constant.dart';
import '../../constants/string_const.dart';
import '../../core/app_colors.dart';
import '../../core/app_textstyles.dart';
import '../../routing/router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Center(
        child: Padding(
          padding: .all(NumberConstant.horizontalPadding),
          child: Column(
            mainAxisAlignment: .center,
            spacing: 16,
            children: [
              Text(StringConst.homePlaceholder, style: AppTextStyles.title),
              TextButton(
                onPressed: () => context.goNamed(
                  AppRouter.detailName,
                  pathParameters: {'id': '1'},
                ),
                child: Text(StringConst.openDetail),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
