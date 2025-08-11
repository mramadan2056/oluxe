
 
 
import 'package:oluxe/core/networking/base/decodable.dart';

class City extends Decodable<City>{
  City({
    this.id,
    this.title,
    this.states,});

  City.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    if (json['states'] != null) {
      states = [];
      json['states'].forEach((v) {
        states?.add(StateData.fromJson(v));
      });
    }
  }
  int? id;
  String? title;
  List<StateData>? states;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['title'] = title;
    if (states != null) {
      map['states'] = states?.map((v) => v.toJson()).toList();
    }
    return map;
  }

  @override
  City decode(data) {
    return City.fromJson(data);
  }

}

class StateData {
  StateData({
    this.id,
    this.title,
    this.cityId,});

  StateData.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    cityId = json['city_id'];
  }
  int? id;
  String? title;
  int? cityId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['title'] = title;
    map['city_id'] = cityId;
    return map;
  }

}