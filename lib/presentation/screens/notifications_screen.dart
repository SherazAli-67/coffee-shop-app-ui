import 'package:material_ui/material_ui.dart';

import '../../constants/number_constant.dart';
import '../../constants/string_const.dart';
import '../../core/app_colors.dart';
import '../../core/app_data.dart';
import '../../core/app_textstyles.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: .fromLTRB(
            NumberConstant.horizontalPadding,
            16,
            NumberConstant.horizontalPadding,
            0,
          ),
          child: Column(
            crossAxisAlignment: .start,
            spacing: 16,
            children: [
              Text(
                StringConst.notificationsTitle,
                style: AppTextStyles.tabTitle,
              ),
              Expanded(
                child: AppData.notifications.isEmpty
                    ? Center(
                        child: Text(
                          StringConst.emptyNotifications,
                          style: AppTextStyles.emptyState,
                        ),
                      )
                    : ListView.separated(
                        itemCount: AppData.notifications.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final item = AppData.notifications[index];
                          return Column(
                            crossAxisAlignment: .start,
                            spacing: 4,
                            children: [
                              Text(
                                item.title,
                                style: AppTextStyles.productTitle,
                              ),
                              Text(
                                item.body,
                                style: AppTextStyles.productSubtitle,
                              ),
                            ],
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
