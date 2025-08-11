import 'package:oluxe/core/networking/base/decodable.dart';

class AddressModel extends Decodable<AddressModel> {
  String? name;
  String? phone;
  String? email;
  String? block;
  String? street;
  String? building;
  String? avenue;
  String? floor;
  String? flat;
  String? additionalInfo;
  String? countryCode;

  AddressModel({
    this.name,
    this.phone,
    this.email,
    this.block,
    this.street,
    this.building,
    this.avenue,
    this.floor,
    this.flat,
    this.additionalInfo,
    this.countryCode,
  });

  AddressModel.fromJson(dynamic json) {
    name = json['name'];
    phone = json['phone'];
    email = json['email'];
    block = json['block'];
    street = json['street'];
    building = json['building'];
    avenue = json['avenue'];
    floor = json['floor'];
    flat = json['flat'];
    additionalInfo = json['additional_info'];
    countryCode = json['country_code'];
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'phone': phone,
      'email': email,
      'block': block,
      'street': street,
      'building': building,
      'avenue': avenue,
      'floor': floor,
      'flat': flat,
      'additional_info': additionalInfo,
      'country_code': countryCode,
    };
  }

  @override
  AddressModel decode(data) {
    return AddressModel.fromJson(data);
  }
}
