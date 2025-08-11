import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:oluxe/core/styles/text_styles.dart';

import '../../navigation_controller.dart';
import '../widgets/home_navigation_bar.dart';

class MainNavigationScreen extends StatelessWidget {
  MainNavigationScreen({super.key});
  final NavigationController navController = Get.find<NavigationController>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: AppBar(title: Text(navController.titles[navController.selectedIndex.value].tr, style: TextStyle(fontSize: 20.sp,  fontWeight: FontWeight.w700, color: Colors.white),)),
        body: navController.screens[navController.selectedIndex.value],
        bottomNavigationBar: HomeNavigationBar(
          index: navController.selectedIndex.value,
          onTap: navController.changeIndex,
        ),
      ),
    );
  }
}
