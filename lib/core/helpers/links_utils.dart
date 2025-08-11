import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../utlis.dart';

class LinkHelper {
  static Future<void> openWhatsApp({String? phoneNumber, String? link}) async {
    String? whatsappUrl = link ?? (phoneNumber != null ? "https://wa.me/$phoneNumber" : null);

    if (whatsappUrl == null || whatsappUrl.isEmpty) {
      _showErrorMessage('invalid_whatsapp_url'.tr);
      throw "A valid phone number or link must be provided to open WhatsApp.";
    }

    await _launchUrl(whatsappUrl);
  }

  static Future<void> openLink(String url) async {
    if (url.isEmpty) {
      _showErrorMessage('invalid_url'.tr);
      throw "Invalid URL provided.";
    }

    await _launchUrl(url);
  }

  static Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      _showErrorMessage('cannot_open_link'.tr);
      throw "Could not launch the provided link.";
    }
  }

  static void _showErrorMessage(String message) {
    Utils.showSnackBar(message);
  }

  static Future<void> openMap(String input) async {
    final Uri url = Uri.parse(input);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw "Could not launch $url";
    }
  }

  static Future<void> makePhoneCall(String phoneNumber) async {
    if (phoneNumber.isEmpty) {
      _showErrorMessage('invalid_phone_number'.tr);
      throw "Invalid phone number provided.";
    }

    final Uri callUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(callUri)) {
      await launchUrl(callUri);
    } else {
      _showErrorMessage('cannot_make_call'.tr);
      throw "Could not initiate the phone call.";
    }
  }
}
