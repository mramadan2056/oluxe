import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
 import 'core/binding.dart';
import 'core/constants/app_constants.dart';
import 'core/helpers/lang/translation_service.dart';
import 'core/helpers/logger_utils.dart';
import 'core/helpers/storage/local_storage.dart';
import 'core/helpers/storage/shared_preferences.dart';
import 'core/routes/app_pages.dart';
import 'core/styles/app_style.dart';

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp();

  Binding().dependencies();

  HttpOverrides.global = MyHttpOverrides();
  await SharedPreferencesHelper().init();
  await LocalStorageHelper().init();
  // await FirebaseNotifications().setUpFirebase();
  // Get.put(OnBoardingController());
  // Get.put(SettingsController());

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();

  static void restartAppMethod(BuildContext context) {
    context.findAncestorStateOfType<_MyAppState>()?.restartApp();
  }
}

class _MyAppState extends State<MyApp> {
 
  Key key = UniqueKey();

  void restartApp() {
    Get.reset();
    Binding().dependencies();
    setState(() {
      key = UniqueKey();
    });
  }
 

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => GetMaterialApp(
        scrollBehavior: ScrollConfiguration.of(context).copyWith(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
        ),
        navigatorKey: navigatorKey,
        key: key,
        debugShowCheckedModeBanner: false,
        enableLog: false,
        logWriterCallback: Logger.write,
        initialRoute: Routes.splashScreen,
        getPages: AppPages.routes,
        locale: getLocal(),
        fallbackLocale: TranslationService.fallbackLocale,
        translations: TranslationService(),
        theme: AppStyles.appTheme,
      ),
    );
  }

  Locale getLocal() {
    try {
      final sharedPrefs = SharedPreferencesHelper();
      final savedLanguage = sharedPrefs.getLocale();
      
      print('Saved language from storage: $savedLanguage');
      
      if (savedLanguage != null && savedLanguage.isNotEmpty) {
        // Return saved language
        return Locale(savedLanguage, savedLanguage == 'ar' ? 'SA' : 'US');
      } else {
        // Default to Arabic
        return const Locale('ar', 'SA');
      }
    } catch (e) {
      print('Error getting locale from storage: $e');
      // Fallback to Arabic
      return const Locale('ar', 'SA');
    }
  }
}
