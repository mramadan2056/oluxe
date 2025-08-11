 
import 'package:oluxe/core/networking/base/decodable.dart';

class VendorModel extends Decodable<VendorModel> {
  int? id;
  String? name;
  String? address;
  String? description;
  LocationModel? location;
  String? mainImage;
  List<String>? images;

  VendorModel({
    this.id,
    this.name,
    this.address,
    this.description,
    this.location,
    this.mainImage,
    this.images,
  });

  VendorModel.fromJson(dynamic json) {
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
    } else {
      images = [];
    }
  }

  @override
  VendorModel decode(data) {
    return VendorModel.fromJson(data);
  }
}

class LocationModel {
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

  Map<String, dynamic> toJson() {
    return {
      'lat': lat,
      'lng': lng,
    };
  }
}
