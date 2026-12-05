import 'package:e_commerce_app/common/widgets/login/successScreen/successScreen.dart';
import 'package:e_commerce_app/features/authentication/screens/login.dart';
import 'package:e_commerce_app/utils/constants/image_strings.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/constants/text_strings.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(CupertinoIcons.clear_circled_solid),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                AppTexts.verifyEmailTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: AppSizes.spaceBtwSections),
              Text(
                AppTexts.verifyEmailSubtitle,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSizes.spaceBtwSections),
              Image.asset(
                isDarkMode
                    ? AppImages.deliverableEmailIllustrationDark
                    : AppImages.deliverableEmailIllustration,
                width: double.infinity,
                height: 220,
                cacheWidth: 720,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: AppSizes.spaceBtwSections),
              ElevatedButton(
                onPressed: () {
                  Get.to(
                    () => SuccessScreens(
                      image: isDarkMode
                          ? AppImages.successScreenIllustrationDark
                          : AppImages.successScreenIllustration,
                      title: AppTexts.successTitle,
                      subtitle: AppTexts.successSubtitle,
                      buttonText: AppTexts.successButton,
                      onPressed: () {
                        Get.offAll(() => const LoginScreen());
                      },
                    ),
                  );
                },
                child: Text(AppTexts.verifyEmailButton),
              ),
              const SizedBox(height: AppSizes.spaceBtwSections),

              ///Titile and subtitle
              Text(
                AppTexts.verifyEmailResendTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: AppSizes.spaceBtwSections),
              Text(
                AppTexts.verifyEmailResendSubtitle,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSizes.spaceBtwSections),

              ///Buttons
              ElevatedButton(
                onPressed: () {
                  // Handle resend email logic here
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(AppTexts.verificationEmailResent),
                    ),
                  );
                },
                child: const Text(AppTexts.resendEmail),
              ),
              const SizedBox(height: AppSizes.spaceBtwSections),
              TextButton(
                onPressed: () {
                  Get.offAll(() => const LoginScreen());
                },
                child: const Text(AppTexts.backToLogin),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
