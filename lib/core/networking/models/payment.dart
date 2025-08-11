
 import 'package:oluxe/core/networking/base/decodable.dart';
 
class Payment extends Decodable<Payment>{
  Payment({
    this.url,});

  Payment.fromJson(dynamic json) {
    url = json['payment_url'];
    htmlOrder = json['htmlOrder'];
  }
  String? url;
  String? htmlOrder;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['payment_url'] = url;
    map['htmlOrder'] = htmlOrder;
    return map;
  }

  @override
  Payment decode(data) {
    return Payment.fromJson(data);
  }

}