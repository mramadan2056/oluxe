 import 'package:get/get.dart';
import 'package:oluxe/core/networking/base/decodable.dart';

class CountryModel implements Decodable<CountryModel> {
  int? id;
 
  String? name;
 
  String? flag;
   String? key;

  CountryModel({
    this.id,
 
    this.name,
 
    this.flag,
    this.key,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
      id: json['id'],
      name: json['name'],
       flag: json['flag'],
      key: json['key'],
    );
  }

  @override
  CountryModel decode(dynamic json) {
    final Map<String, dynamic> data = json as Map<String, dynamic>;
    id = data['id'];
     name = data['name'];
     flag = data['flag'];
    key = data['key'];
    return this;
  }

  String get displayCode => "$flag +$key";
  
 

  Map<String, dynamic> toJson() {
    return {
      'id': id,
       'name': name,
       'emoji': flag,
      'phone_code': key,
    };
  }
}
