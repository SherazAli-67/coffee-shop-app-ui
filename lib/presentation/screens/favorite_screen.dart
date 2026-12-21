import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../constants/number_constant.dart';
import '../../constants/string_const.dart';
import '../../core/app_colors.dart';
import '../../core/app_data.dart';
import '../../core/app_textstyles.dart';
import '../../routing/router.dart';
import '../providers/shop_provider.dart';
import '../widgets/product_card.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shop = context.watch<ShopProvider>();
    final favorites = AppData.products
        .where((product) => shop.isFavorite(product.id))
        .toList();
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
              Text(StringConst.favoriteTitle, style: AppTextStyles.tabTitle),
              Expanded(
                child: favorites.isEmpty
                    ? Center(
                        child: Text(
                          StringConst.emptyFavorites,
                          style: AppTextStyles.emptyState,
                        ),
                      )
                    : GridView.builder(
                        itemCount: favorites.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 16,
                              crossAxisSpacing: 16,
                              childAspectRatio:
                                  NumberConstant.productCardWidth /
                                  NumberConstant.productCardHeight,
                            ),
                        itemBuilder: (context, index) {
                          final product = favorites[index];
                          return ProductCard(
                            product: product,
                            onTap: () => context.goNamed(
                              AppRouter.detailName,
                              pathParameters: {'id': product.id},
                            ),
                            onAdd: () => shop.addToCart(product),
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
