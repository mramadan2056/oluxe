import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MoreState {
  late AnimationController fadeController;
  late AnimationController slideController;
  late Animation<double> fadeAnimation;
  late Animation<Offset> slideAnimation;

  void dispose() {
    fadeController.dispose();
    slideController.dispose();
  }
}
