import 'package:material_ui/material_ui.dart';

import '../../constants/number_constant.dart';
import '../../core/app_colors.dart';
import '../../core/app_textstyles.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.width,
  });

  final String label;
  final VoidCallback onPressed;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: NumberConstant.primaryButtonHeight,
      child: Material(
        color: AppColors.primaryOrangeColor,
        borderRadius: .circular(NumberConstant.primaryButtonRadius),
        child: InkWell(
          onTap: onPressed,
          borderRadius: .circular(NumberConstant.primaryButtonRadius),
          child: Center(child: Text(label, style: AppTextStyles.primaryButton)),
        ),
      ),
    );
  }
}
