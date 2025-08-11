import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../../core/constants/image_paths.dart';
import '../../../../core/widgets/app_images.dart';
import '../../controller/onboarding_controller.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _bounceAnimation;
  late OnBoardingController _onBoardingController;

  @override
  void initState() {
    super.initState();

    _onBoardingController = Get.put(OnBoardingController());

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _onBoardingController.init();
    });

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _bounceAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          AppImage.asset(
            ImagePaths.splashImage,
            fit: BoxFit.fill,
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
          ),
          ScaleTransition(
            scale: _bounceAnimation,
            child: AppImage.asset(
              ImagePaths.logoIcon,
              height: 118,
              width: 207, 
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
