// import 'package:package_info_plus/package_info_plus.dart';
//
//
// class VersionHelper {
//   final SettingsModel settings;
//
//   VersionHelper({required this.settings});
//
//   Future<bool> get isUnderReview async {
//     final PackageInfo packageInfo = await PackageInfo.fromPlatform();
//     final String currentVersion = packageInfo.version;
//     return settings.enableInReview &&
//         (currentVersion == settings.currentInReviewVersion);
//   }
//
//   Future<bool> get isUpdateRequired async {
//     if (settings.latestVersion == null || settings.latestVersion!.isEmpty) {
//       return false;
//     } else {
//       final PackageInfo packageInfo = await PackageInfo.fromPlatform();
//       final Version currentVersion = Version.parse(packageInfo.version);
//       final Version latest = Version.parse(settings.latestVersion!);
//
//       return currentVersion < latest;
//     }
//   }
// }
