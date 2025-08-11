import 'package:oluxe/core/networking/base/decodable.dart';

class LocalizedString {
  final String? en;
  final String? ar;

  const LocalizedString({this.en, this.ar});

  factory LocalizedString.fromJson(Map<String, dynamic>? json) {
    if (json == null) return const LocalizedString();
    return LocalizedString(
      en: json['en']?.toString(),
      ar: json['ar']?.toString(),
    );
  }

  String? byLocaleCode(String? languageCode) {
    if (languageCode == 'ar') return ar ?? en;
    return en ?? ar;
  }
}

class AppImages {
  final String? logo;
  final String? whiteLogo;
  final String? favicon;

  const AppImages({this.logo, this.whiteLogo, this.favicon});

  factory AppImages.fromJson(Map<String, dynamic>? json) {
    if (json == null) return const AppImages();
    return AppImages(
      logo: json['logo']?.toString(),
      whiteLogo: json['white_logo']?.toString(),
      favicon: json['favicon']?.toString(),
    );
  }
}

class SocialLinks {
  final String? facebook;
  final String? twitter;
  final String? instagram;
  final String? linkedin;
  final String? youtube;
  final String? snapchat;

  const SocialLinks({
    this.facebook,
    this.twitter,
    this.instagram,
    this.linkedin,
    this.youtube,
    this.snapchat,
  });

  factory SocialLinks.fromJson(Map<String, dynamic>? json) {
    if (json == null) return const SocialLinks();
    return SocialLinks(
      facebook: json['facebook']?.toString(),
      twitter: json['twitter']?.toString(),
      instagram: json['instagram']?.toString(),
      linkedin: json['linkedin']?.toString(),
      youtube: json['youtube']?.toString(),
      snapchat: json['snapchat']?.toString(),
    );
  }
}

class ContactInfo {
  final String? email;
  final String? whatsapp;
  final String? mobile;
  final String? technicalSupport;

  const ContactInfo({this.email, this.whatsapp, this.mobile, this.technicalSupport});

  factory ContactInfo.fromJson(Map<String, dynamic>? json) {
    if (json == null) return const ContactInfo();
    return ContactInfo(
      email: json['email']?.toString(),
      whatsapp: json['whatsapp']?.toString(),
      mobile: json['mobile']?.toString(),
      technicalSupport: json['technical_support']?.toString(),
    );
  }
}

class OtherSettings {
  final String? privacyPolicy;
  final String? terms;
  final String? aboutUs;
  final String? forceUpdate;

  const OtherSettings({this.privacyPolicy, this.terms, this.aboutUs, this.forceUpdate});

  factory OtherSettings.fromJson(Map<String, dynamic>? json) {
    if (json == null) return const OtherSettings();
    return OtherSettings(
      privacyPolicy: json['privacy_policy']?.toString(),
      terms: json['terms']?.toString(),
      aboutUs: json['about_us']?.toString(),
      forceUpdate: json['force_update']?.toString(),
    );
  }
}

class AppSettings extends Decodable<AppSettings> {
  final LocalizedString appName;
  final LocalizedString appDescription;
  final String? address;
  final OtherSettings other;
  final SocialLinks social;
  final AppImages images;
  final ContactInfo contactInfo;
  final List<String> supportedCountries;
  final Map<String, dynamic>? aboutApp;
  final dynamic appGallery;
  final Map<String, String> themeSections;

  AppSettings({
    required this.appName,
    required this.appDescription,
    required this.address,
    required this.other,
    required this.social,
    required this.images,
    required this.contactInfo,
    required this.supportedCountries,
    required this.aboutApp,
    required this.appGallery,
    required this.themeSections,
  });

  factory AppSettings.fromJson(Map<String, dynamic> json) {
    return AppSettings(
      appName: LocalizedString.fromJson(json['app_name'] as Map<String, dynamic>?),
      appDescription: LocalizedString.fromJson(json['app_description'] as Map<String, dynamic>?),
      address: json['address']?.toString(),
      other: OtherSettings.fromJson(json['other'] as Map<String, dynamic>?),
      social: SocialLinks.fromJson(json['social'] as Map<String, dynamic>?),
      images: AppImages.fromJson(json['images'] as Map<String, dynamic>?),
      contactInfo: ContactInfo.fromJson(json['contact_us'] as Map<String, dynamic>?),
      supportedCountries: (json['supported_countries'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? const [],
      aboutApp: json['about_app'] as Map<String, dynamic>?,
      appGallery: json['app_gallery'],
      themeSections: (json['theme_sections'] as Map<String, dynamic>?)?.map((key, value) => MapEntry(key.toString(), value.toString())) ?? const {},
    );
  }

  @override
  AppSettings decode(data) {
    // data may be wrapped depending on backend; if response contains directly the structure under data
    if (data is Map<String, dynamic>) {
      // Some APIs wrap the content under 'data'
      final Map<String, dynamic> root = data.containsKey('data') && data['data'] is Map<String, dynamic>
          ? data['data'] as Map<String, dynamic>
          : data;
      return AppSettings.fromJson(root);
    }
    return this;
  }
}




