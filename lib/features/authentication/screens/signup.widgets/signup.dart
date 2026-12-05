import "package:e_commerce_app/common/widgets/authentication/signup/signup_form.dart";
import "package:e_commerce_app/common/widgets/login/form_divider.dart";
import "package:e_commerce_app/common/widgets/login/signup/social_button.dart";
import "package:e_commerce_app/utils/constants/image_strings.dart";
import "package:e_commerce_app/utils/constants/sizes.dart";
import "package:e_commerce_app/utils/constants/text_strings.dart";
import "package:flutter/material.dart";

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ///Title
              Text(
                AppTexts.signUpTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: AppSizes.spaceBtwSections),

              ///Form
              const SignupForm(),

              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: AppSizes.spaceBtwSections),
                  AppFormDivider(dividerText: AppTexts.loginDivider),

                  const SizedBox(height: AppSizes.spaceBtwSections),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppSocialButton(
                        imagePath: AppImages.googleLogo,
                        onPressed: () {},
                      ),
                      const SizedBox(width: AppSizes.spaceBtwItems),
                      AppSocialButton(
                        imagePath: AppImages.facebookLogo,
                        isDarkMode: dark,
                        tintInDarkMode: true,
                        onPressed: () {},
                      ),
                      const SizedBox(width: AppSizes.spaceBtwItems),
                      AppSocialButton(
                        imagePath: AppImages.instagramLogo,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
