
class AreaModel {
  final String id;
  final String nameAr;
  final String nameEn;

  AreaModel({
    required this.id,
    required this.nameAr,
    required this.nameEn,
  });

  @override
  String toString() => nameAr;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AreaModel && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}

class Address {
  final int? id;
  final String title;
  final String address;
  final double latitude;
  final double longitude;
  final String? buildingNumber;
  final String? floor;
  final String? apartment;
  final String? notes;
  final bool isDefault;

  Address({
    this.id,
    required this.title,
    required this.address,
    required this.latitude,
    required this.longitude,
    this.buildingNumber,
    this.floor,
    this.apartment,
    this.notes,
    this.isDefault = false,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      id: json['id'],
      title: json['title'] ?? '',
      address: json['address'] ?? '',
      latitude: double.tryParse(json['latitude']?.toString() ?? '0') ?? 0.0,
      longitude: double.tryParse(json['longitude']?.toString() ?? '0') ?? 0.0,
      buildingNumber: json['building_number'],
      floor: json['floor'],
      apartment: json['apartment'],
      notes: json['notes'],
      isDefault: json['is_default'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      if (buildingNumber != null) 'building_number': buildingNumber,
      if (floor != null) 'floor': floor,
      if (apartment != null) 'apartment': apartment,
      if (notes != null) 'notes': notes,
      'is_default': isDefault,
    };
  }

  Address copyWith({
    int? id,
    String? title,
    String? address,
    double? latitude,
    double? longitude,
    String? buildingNumber,
    String? floor,
    String? apartment,
    String? notes,
    bool? isDefault,
  }) {
    return Address(
      id: id ?? this.id,
      title: title ?? this.title,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      buildingNumber: buildingNumber ?? this.buildingNumber,
      floor: floor ?? this.floor,
      apartment: apartment ?? this.apartment,
      notes: notes ?? this.notes,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}
