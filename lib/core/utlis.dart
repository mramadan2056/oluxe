import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import 'constants/app_colors.dart';

class HexColor extends Color {
  static int _getColorFromHex(String hexColor) {
    hexColor = hexColor.toUpperCase().replaceAll("#", "");
    if (hexColor.length == 6) {
      hexColor = "FF" + hexColor;
    }
    return int.parse(hexColor, radix: 16);
  }

  HexColor(final String hexColor) : super(_getColorFromHex(hexColor));
}

class Utils {
  static String getErrorFromJson(Map<String, dynamic>? json) {
    print("getErrorFromJson: $json");
    var buffer = new StringBuffer();
    if (json == null) {
      buffer.write("Unknown error");
      return buffer.toString();
    }
    if (json["errors"] != null) {
      Map<String, dynamic> errors = json["errors"];
      errors.forEach((key, value) {
        (value as List).forEach((element) {
          buffer.write(element + "\n");
        });
      });
    }

    if (buffer.toString().isEmpty) {
      if (json["message"] != null) {
        buffer.write(json["message"]);
      }
    }
    return buffer.toString();
  }

  static showSnackBar(String message) {
    Get.showSnackbar(GetSnackBar(
      message: message,
      backgroundColor: AppColors.blackColor,
      borderRadius: 10,
      isDismissible: true,
      margin: EdgeInsets.symmetric(horizontal: 20),
      snackPosition: SnackPosition.TOP,
      duration: Duration(seconds: 2),
    ));
  }

  static void showSheet(BuildContext context, Widget widget, {bool isScrollable = false}) {
    showModalBottomSheet(
        context: context,
        clipBehavior: Clip.antiAlias,
        // showDragHandle: true,
        backgroundColor: AppColors.whiteColor,
        isScrollControlled: isScrollable,
        useSafeArea: true,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
          topRight: Radius.circular(16),
          topLeft: Radius.circular(16),
        )),
        builder: (context) {
          return Container(
              // height: Get.height * height,
              padding: MediaQuery.of(context).viewInsets,
              child: widget);
        });
  }

  static Future<void> customLaunch(command) async {
    if (await canLaunch(command)) {
      await launch(command);
    } else {
      print(' could not launch $command');
    }
  }
}

extension FirstItemOrNullExtension<E> on Iterable<E> {
  E? firstItemOrNull(bool Function(E) test) {
    for (E element in this) {
      if (test(element)) return element;
    }
    return null;
  }
}

extension EmailValidator on String? {
  bool isValidEmail() {
    return RegExp(
            r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$')
        .hasMatch(this ?? "");
  }
}
