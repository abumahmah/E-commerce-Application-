import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:e_commerce_app/features/authentication/screens/login.dart';

class OnBoardingController extends GetxController {
  static OnBoardingController get instance => Get.find();

  // Variables
  final PageController pageController = PageController();
  RxInt currentIndex = 0.obs;

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  // Update Current Index when Page Scroll
  void updatePageIndicator(int index) {
    currentIndex.value = index;
  }

  // Jump to the specific dot selected page.
  void dotNavigationClick(int index) {
    currentIndex.value = index;
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void nextPage() {
    final currentPage = pageController.hasClients
        ? pageController.page?.round() ?? currentIndex.value
        : currentIndex.value;

    if (currentPage < 2) {
      currentIndex.value = currentPage + 1;
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      goToLogin();
    }
  }

  void goToLogin() {
    Get.offAll(() => const LoginScreen());
  }
}
