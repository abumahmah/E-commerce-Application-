import 'package:e_commerce_app/features/authentication/screens/password_configuration/reset_password.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: const Text(AppTexts.forgotPasswordTitle),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ///Headings
              Text(
                AppTexts.forgotPasswordTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: AppSizes.spaceBtwSections),
              const Text(
                AppTexts.forgotPasswordDescription,
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),

              ///Text fields
              const SizedBox(height: AppSizes.spaceBtwSections),
              TextField(
                decoration: InputDecoration(
                  labelText: AppTexts.loginEmailLabel,
                  hintText: AppTexts.loginEmailHint,
                  border: const OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.email_outlined),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: AppSizes.spaceBtwSections),

              ///Submit button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Get.to(() => const ResetPasswordScreen());
                  },
                  child: const Text(AppTexts.forgotPasswordSubmit),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
