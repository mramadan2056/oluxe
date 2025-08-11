import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/services.dart';

class DeviceHelper {
  static Future<String> getDeviceUniqueId() async {
    String deviceId = "simulator";
    DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
    
    try {
      if (Platform.isAndroid) {
        AndroidDeviceInfo deviceData = await deviceInfoPlugin.androidInfo;
        deviceId = "${deviceData.id}_${deviceData.brand}";
      } else if (Platform.isIOS) {
        IosDeviceInfo deviceData = await deviceInfoPlugin.iosInfo;
        deviceId = "${deviceData.model}_${deviceData.identifierForVendor}";
      }
    } on PlatformException {
      deviceId = "${Platform.operatingSystem}_simulator";
    }
    
    return deviceId;
  }
}
