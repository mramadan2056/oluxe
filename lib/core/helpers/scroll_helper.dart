import 'package:flutter/widgets.dart';

typedef ScrollEndCallback = void Function();

class ScrollHelper {
  static ScrollController createScrollController({
    required ScrollEndCallback onEndReached,
    double threshold = 50.0,
  }) {
    final ScrollController controller = ScrollController();

    controller.addListener(() {
      if (controller.position.pixels >=
          controller.position.maxScrollExtent - threshold) {
        onEndReached();
      }
    });

    return controller;
  }
}
