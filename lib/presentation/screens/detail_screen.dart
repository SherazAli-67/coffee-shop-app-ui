import 'package:material_ui/material_ui.dart';

import '../../constants/number_constant.dart';
import '../../constants/string_const.dart';
import '../../core/app_colors.dart';
import '../../core/app_textstyles.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Center(
        child: Padding(
          padding: .all(NumberConstant.horizontalPadding),
          child: Text(
            '${StringConst.detailPlaceholder} $productId',
            style: AppTextStyles.title,
            textAlign: .center,
          ),
        ),
      ),
    );
  }
}
