 class LanguageModel {
  final String code;
  final String nameEnglish;
  final String nameArabic;
  final String flag;

  LanguageModel({
    required this.code,
    required this.nameEnglish,
    required this.nameArabic,
    required this.flag,
  });

  @override
  String toString() => nameArabic;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LanguageModel && runtimeType == other.runtimeType && code == other.code;

  @override
  int get hashCode => code.hashCode;
}
