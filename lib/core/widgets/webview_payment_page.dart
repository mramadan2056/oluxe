import 'dart:convert';
import 'dart:io';
 
 
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/controller/cart_controller.dart';
import 'package:oluxe/core/routes/arguments.dart';
import 'package:webview_flutter/webview_flutter.dart';
// #docregion platform_imports
// Import for Android features.
import 'package:webview_flutter_android/webview_flutter_android.dart';
// Import for iOS features.
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

 // #enddocregion platform_imports

class WebviewPaymentPage extends StatefulWidget {
  String? url;

  WebviewPaymentPage(){
    url = Get.arguments?[MyArguments.URL];
  }

  @override
  _WebviewPaymentPageState createState() => _WebviewPaymentPageState();
}

class _WebviewPaymentPageState extends State<WebviewPaymentPage> {
  CartController cartController = Get.find();
  late final WebViewController _controller;
/// دالة آمنة لتحليل JSON الذي قد يكون مشفرًا مرة أو مرتين
Map<String, dynamic>? safeJsonDecode(String source) {
  try {
    // الخطوة الأولى: محاولة التحليل الأولية
    var decodedData = jsonDecode(source);

    // التحقق مما إذا كانت النتيجة نصًا (مشفر مرتين)
    if (decodedData is String) {
      // إذا كان نصًا، قم بتحليله مرة أخرى
      return jsonDecode(decodedData) as Map<String, dynamic>;
    } 
    // التحقق مما إذا كانت النتيجة كائن JSON (مشفر مرة واحدة)
    else if (decodedData is Map<String, dynamic>) {
      return decodedData;
    }

    // في حال كان نوع البيانات غير متوقع
    print('Unexpected data type after first decode: ${decodedData.runtimeType}');
    return null;

  } catch (e) {
    print('JSON Decode Error: $e');
    print('Problematic source string: "$source"'); // اطبع النص المسبب للمشكلة
    return null; // إرجاع null عند حدوث أي خطأ
  }
}
  @override
  void initState() {
    super.initState();
    _controller = _initController(widget.url ?? "about:blank");
  }

  WebViewController _initController(String url) {
    // #docregion platform_features
    late final PlatformWebViewControllerCreationParams params;
    if (WebViewPlatform.instance is WebKitWebViewPlatform) {
      params = WebKitWebViewControllerCreationParams(
        allowsInlineMediaPlayback: true,
        mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
      );
    } else {
      params = const PlatformWebViewControllerCreationParams();
    }

    final WebViewController controller =
    WebViewController.fromPlatformCreationParams(params);
    // #enddocregion platform_features

    controller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            debugPrint('WebView is loading (progress : $progress%)');
          },
          onPageStarted: (String url) {
            debugPrint('Page started loading: $url');
          },
          onPageFinished: (String url) async {
            debugPrint('Page finished loading: $url');

            String? html = (await _controller.runJavaScriptReturningResult(
                "document.documentElement.innerText"))
                .toString();
            debugPrint("finished url: $url \n html: $html");
            if(html == null) return;
            try {
              debugPrint(
                  "finished url: $url \n try convert json: ${html.toString()}");

           Map<String, dynamic>? json = (Platform.isIOS)
                  ? jsonDecode(html)
                  : jsonDecode(jsonDecode(html)); 
              debugPrint("finished url: $url \n json: $json");
              if (json != null) {
                if (json['data'] != null) {
                  debugPrint("json success: $json");
                   Get.back(result: json['data']);
                } else if (json.containsKey("error") || json.containsKey("failed")) {
                  Get.back(result: null);
                }
              }
            }catch(e , stackTrace){
              debugPrint("html error : ${e.toString()  } $stackTrace ");
            }
          },
          onWebResourceError: (WebResourceError error) {
            debugPrint('''
Page resource error:
  code: ${error.errorCode}
  description: ${error.description}
  errorType: ${error.errorType}
  isForMainFrame: ${error.isForMainFrame}
          ''');
          },
          onUrlChange: (UrlChange change) {
            debugPrint('url change to ${change.url}');
          },
        ),
      )
      ..addJavaScriptChannel(
        'Toaster',
        onMessageReceived: (JavaScriptMessage message) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(message.message)),
          );
        },
      )
      ..loadRequest(Uri.parse(url));

    // #docregion platform_features
    if (controller.platform is AndroidWebViewController) {
      AndroidWebViewController.enableDebugging(true);
      (controller.platform as AndroidWebViewController)
          .setMediaPlaybackRequiresUserGesture(false);
    }
    // #enddocregion platform_features

    return controller;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("payment".tr,
             ),
       
      ),
      backgroundColor: Colors.white70,
      body: PopScope(
        canPop: false,
        onPopInvoked : (didPop){
          if (didPop) {
            return;
          }
          cartController.getCartItems(true);
          Get.back();
        },
        child: WebViewWidget(controller: _controller),
      ),
    );
  }
}
