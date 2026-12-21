import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../constants/number_constant.dart';
import '../../constants/string_const.dart';
import '../../core/app_colors.dart';
import '../../core/app_textstyles.dart';
import '../../core/asset_res.dart';
import '../providers/shop_provider.dart';
import '../widgets/primary_button.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shop = context.watch<ShopProvider>();
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: .fromLTRB(
            NumberConstant.horizontalPadding,
            16,
            NumberConstant.horizontalPadding,
            16,
          ),
          child: Column(
            crossAxisAlignment: .start,
            spacing: 16,
            children: [
              Text(StringConst.cartTitle, style: AppTextStyles.tabTitle),
              Expanded(
                child: shop.cartItems.isEmpty
                    ? Center(
                        child: Text(
                          StringConst.emptyCart,
                          style: AppTextStyles.emptyState,
                        ),
                      )
                    : ListView.separated(
                        itemCount: shop.cartItems.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final item = shop.cartItems[index];
                          return Row(
                            spacing: 12,
                            children: [
                              ClipRRect(
                                borderRadius: .circular(
                                  NumberConstant.productImageRadius,
                                ),
                                child: Image.asset(
                                  item.product.id == '1'
                                      ? AssetRes.detailHero
                                      : item.product.image,
                                  width: 64,
                                  height: 64,
                                  fit: .cover,
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: .start,
                                  spacing: 4,
                                  children: [
                                    Text(
                                      item.product.detailName,
                                      style: AppTextStyles.productTitle,
                                    ),
                                    Text(
                                      '${item.size} · ${item.quantity}',
                                      style: AppTextStyles.productSubtitle,
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                '\$ ${item.lineTotal.toStringAsFixed(2)}',
                                style: AppTextStyles.productPrice,
                              ),
                            ],
                          );
                        },
                      ),
              ),
              if (shop.cartItems.isNotEmpty) ...[
                Row(
                  children: [
                    Text(
                      StringConst.priceLabel,
                      style: AppTextStyles.priceLabel,
                    ),
                    const Spacer(),
                    Text(
                      '\$ ${shop.cartTotal.toStringAsFixed(2)}',
                      style: AppTextStyles.detailPrice,
                    ),
                  ],
                ),
                PrimaryButton(
                  label: StringConst.buyNow,
                  onPressed: shop.clearCart,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
