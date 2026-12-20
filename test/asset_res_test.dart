import 'package:coffee_shop_app/core/asset_res.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('image assets are bundled', () async {
    const paths = [
      AssetRes.onboardingHero,
      AssetRes.avatar,
      AssetRes.coffeeCappuccinoChocolate,
      AssetRes.coffeeCappuccinoOat,
      AssetRes.coffeeHeartArt,
      AssetRes.coffeeGreenCup,
      AssetRes.detailHero,
    ];
    for (final path in paths) {
      final data = await rootBundle.load(path);
      expect(data.lengthInBytes, greaterThan(0), reason: path);
    }
  });

  test('svg assets are bundled', () async {
    const paths = [
      AssetRes.icHome,
      AssetRes.icFavorite,
      AssetRes.icBag,
      AssetRes.icBell,
      AssetRes.icSearch,
      AssetRes.icFilter,
      AssetRes.icStar,
      AssetRes.icPlus,
      AssetRes.icArrowDown,
      AssetRes.icArrowLeft,
      AssetRes.icHeart,
      AssetRes.onboardingPager,
    ];
    for (final path in paths) {
      final data = await rootBundle.load(path);
      expect(data.lengthInBytes, greaterThan(0), reason: path);
    }
  });

  test('font assets are bundled', () async {
    const paths = [
      'assets/fonts/Sora-Light.ttf',
      'assets/fonts/Sora-Regular.ttf',
      'assets/fonts/Sora-SemiBold.ttf',
      'assets/fonts/Roboto-Light.ttf',
    ];
    for (final path in paths) {
      final data = await rootBundle.load(path);
      expect(data.lengthInBytes, greaterThan(0), reason: path);
    }
  });
}
