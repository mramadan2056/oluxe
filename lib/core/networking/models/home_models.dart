
import 'package:oluxe/core/networking/base/decodable.dart';

class HomeData extends Decodable<HomeData> {
  int? id;
  String? title;
  String? description;
  String? type;
  List<dynamic>? records;
  String? displayType;
  int? gridColumnsCount;

  HomeData({
    this.id,
    this.title,
    this.description,
    this.type,
    this.records,
    this.displayType,
    this.gridColumnsCount,
  });

  HomeData.fromJson(dynamic json) {
    print('📋 RAW JSON for HomeData: $json');
    print('📋 JSON TYPE: ${json.runtimeType}');
    id = json['id'];
    title = json['title'];
    description = json['description'];
    type = json['type'];
    displayType = json['display_type'];
    gridColumnsCount = json['grid_columns_count'];
    
    if (json['records'] != null) {
      records = [];
      json['records'].forEach((v) {
        print('📋 RAW RECORD: $v');
        print('📋 RECORD TYPE: ${v.runtimeType}');
        if (type == 'ads') {
          records!.add(AdRecord.fromJson(v));
        } else if (type == 'vendors') {
          records!.add(VendorRecord.fromJson(v));
        }
      });
    }
  }

  @override
  HomeData decode(data) {
    return HomeData.fromJson(data);
  }
}

class AdRecord extends Decodable<AdRecord> {
  int? id;
  int? isActive;
  String? startDate;
  String? endDate;
  String? link;
  String? image;

  AdRecord({
    this.id,
    this.isActive,
    this.startDate,
    this.endDate,
    this.link,
    this.image,
  });

  AdRecord.fromJson(dynamic json) {
    print('📋 RAW JSON for AdRecord: $json');
    print('📋 JSON KEYS: ${json.keys.toList()}');
    id = json['id'];
    isActive = json['is_active'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    link = json['link'];
    image = json['image'];
    
    // Debug: Print parsed ad data
    print('📋 AdRecord.fromJson: ID=$id, Image=$image, Active=$isActive');
    print('📋 Raw JSON: $json');
  }

  @override
  AdRecord decode(data) {
    return AdRecord.fromJson(data);
  }
}

class VendorRecord extends Decodable<VendorRecord> {
  int? id;
  String? name;
  String? address;
  String? description;
  LocationModel? location;
  String? mainImage;
  List<String>? images;

  VendorRecord({
    this.id,
    this.name,
    this.address,
    this.description,
    this.location,
    this.mainImage,
    this.images,
  });

  VendorRecord.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    address = json['address'];
    description = json['description'];
    location = json['location'] != null ? LocationModel.fromJson(json['location']) : null;
    mainImage = json['main_image'];
    
    if (json['images'] != null) {
      images = [];
      json['images'].forEach((v) {
        images!.add(v.toString());
      });
    }
  }

  @override
  VendorRecord decode(data) {
    return VendorRecord.fromJson(data);
  }
}

class LocationModel extends Decodable<LocationModel> {
  double? lat;
  double? lng;

  LocationModel({
    this.lat,
    this.lng,
  });

  LocationModel.fromJson(dynamic json) {
    lat = json['lat']?.toDouble();
    lng = json['lng']?.toDouble();
  }

  @override
  LocationModel decode(data) {
    return LocationModel.fromJson(data);
  }
}
