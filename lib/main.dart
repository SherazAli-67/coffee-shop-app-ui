import 'package:material_ui/material_ui.dart';

import 'constants/number_constant.dart';
import 'constants/string_const.dart';
import 'core/app_colors.dart';
import 'core/app_data.dart';
import 'core/app_textstyles.dart';
import 'core/asset_res.dart';
import 'routing/router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: StringConst.appTitle,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: AppColors.blackColor)),
      home: const StarterHomePage(),
    );
  }
}

class StarterHomePage extends StatelessWidget {
  const StarterHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Center(
        child: Padding(
          padding: .all(NumberConstant.horizontalPadding),
          child: Text(
            '${StringConst.appTitle} ${AppRouter.home} ${AppData.items.length} ${AssetRes.imagesPath} ${AssetRes.svgsPath}',
            style: AppTextStyles.title,
            textAlign: .center,
          ),
        ),
      ),
    );
  }
}
