import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'constants/string_const.dart';
import 'core/app_colors.dart';
import 'core/app_textstyles.dart';
import 'presentation/providers/shop_provider.dart';
import 'routing/router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ShopProvider(),
      child: MaterialApp.router(
        title: StringConst.appTitle,
        theme: ThemeData(
          fontFamily: AppTextStyles.sora,
          scaffoldBackgroundColor: AppColors.scaffoldBackgroundColor,
          colorScheme: .fromSeed(
            seedColor: AppColors.primaryOrangeColor,
            primary: AppColors.primaryOrangeColor,
            surface: AppColors.whiteColor,
          ),
        ),
        routerConfig: AppRouter.router,
      ),
    );
  }
}
