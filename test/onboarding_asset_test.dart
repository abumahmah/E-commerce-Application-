import 'package:e_commerce_app/utils/constants/image_strings.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'onboarding asset paths match the actual files in assets/images/onboarding_images',
    () {
      expect(
        AppImages.onBoardingImage1,
        'assets/images/onboarding_images/icons8-search-in-list-96.gif',
      );
      expect(
        AppImages.onBoardingImage2,
        'assets/images/onboarding_images/icons8-card-exchange.gif',
      );
      expect(
        AppImages.onBoardingImage3,
        'assets/images/onboarding_images/icons8-delivery.gif',
      );
    },
  );
}
