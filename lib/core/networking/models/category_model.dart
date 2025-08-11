 

import 'package:oluxe/core/networking/base/decodable.dart';

class CategoryModel extends Decodable<CategoryModel> {
  int? id;
  String? name;

  CategoryModel({
    this.id,
    this.name,
  });

  CategoryModel.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }

  @override
  CategoryModel decode(data) {
    return CategoryModel.fromJson(data);
  }
}
