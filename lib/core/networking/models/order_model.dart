
 
 import 'package:oluxe/core/networking/base/decodable.dart';

class OrderData extends Decodable<OrderData> {
  OrderData({
    this.id,
    this.name,
    this.mobile,
    this.email,
    this.originalTotal,
    this.discountAmount,
    this.finalTotal,
    this.address,
    this.productsAndServices,
  });

  OrderData.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    mobile = json['mobile'];
    email = json['email'];
    originalTotal = json['original_total'];
    discountAmount = json['discount_amount'];
    finalTotal = json['final_total'];
    address = json['address'] != null ? Address.fromJson(json['address']) : null;
    if (json['products_and_services'] != null) {
      productsAndServices = [];
      json['products_and_services'].forEach((v) {
        productsAndServices?.add(ProductAndService.fromJson(v));
      });
    }
  }

  num? id;
  String? name;
  String? mobile;
  String? email;
  String? originalTotal;
  String? discountAmount;
  String? finalTotal;
  Address? address;
  List<ProductAndService>? productsAndServices;

  OrderData copyWith({
    num? id,
    String? name,
    String? mobile,
    String? email,
    String? originalTotal,
    String? discountAmount,
    String? finalTotal,
    Address? address,
    List<ProductAndService>? productsAndServices,
  }) => OrderData(
    id: id ?? this.id,
    name: name ?? this.name,
    mobile: mobile ?? this.mobile,
    email: email ?? this.email,
    originalTotal: originalTotal ?? this.originalTotal,
    discountAmount: discountAmount ?? this.discountAmount,
    finalTotal: finalTotal ?? this.finalTotal,
    address: address ?? this.address,
    productsAndServices: productsAndServices ?? this.productsAndServices,
  );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['mobile'] = mobile;
    map['email'] = email;
    map['original_total'] = originalTotal;
    map['discount_amount'] = discountAmount;
    map['final_total'] = finalTotal;
    if (address != null) {
      map['address'] = address?.toJson();
    }
    if (productsAndServices != null) {
      map['products_and_services'] = productsAndServices?.map((v) => v.toJson()).toList();
    }
    return map;
  }

  @override
  OrderData decode(data) {
    return OrderData.fromJson(data);
  }
}
class ProductAndService {
  ProductAndService({
    this.id,
    this.type,
    this.qty,
    this.time,
    this.date,
    this.priceWithoutOffer,
    this.off,
    this.price,
    this.total,
    this.notes,
  });

  ProductAndService.fromJson(dynamic json) {
    id = json['id'];
    type = json['type'];
    qty = json['qty'];
    time = json['time'];
    date = json['date'];
    priceWithoutOffer = json['price_without_offer'];
    off = json['off'];
    price = json['price'];
    total = json['total'];
    notes = json['notes'];
  }

  num? id;
  String? type;
  dynamic qty;
  String? time;
  String? date;
  String? priceWithoutOffer;
  String? off;
  String? price;
  String? total;
  dynamic notes;

  ProductAndService copyWith({
    num? id,
    String? type,
    dynamic qty,
    String? time,
    String? date,
    String? priceWithoutOffer,
    String? off,
    String? price,
    String? total,
    dynamic notes,
  }) => ProductAndService(
    id: id ?? this.id,
    type: type ?? this.type,
    qty: qty ?? this.qty,
    time: time ?? this.time,
    date: date ?? this.date,
    priceWithoutOffer: priceWithoutOffer ?? this.priceWithoutOffer,
    off: off ?? this.off,
    price: price ?? this.price,
    total: total ?? this.total,
    notes: notes ?? this.notes,
  );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['type'] = type;
    map['qty'] = qty;
    map['time'] = time;
    map['date'] = date;
    map['price_without_offer'] = priceWithoutOffer;
    map['off'] = off;
    map['price'] = price;
    map['total'] = total;
    map['notes'] = notes;
    return map;
  }
}

class Vendors {
  Vendors({
    this.id,
    this.image,
    this.title,
    this.mobile,
    this.rate,});

  Vendors.fromJson(dynamic json) {
    id = json['id'];
    image = json['image'];
    title = json['title'];
    mobile = json['mobile'];
    rate = json['rate'];
  }
  num? id;
  String? image;
  String? title;
  dynamic mobile;
  dynamic? rate;
  Vendors copyWith({  num? id,
    String? image,
    String? title,
    dynamic mobile,
    dynamic? rate,
  }) => Vendors(  id: id ?? this.id,
    image: image ?? this.image,
    title: title ?? this.title,
    mobile: mobile ?? this.mobile,
    rate: rate ?? this.rate,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['image'] = image;
    map['title'] = title;
    map['mobile'] = mobile;
    map['rate'] = rate;
    return map;
  }

}

class Address {
  Address({
    this.id,
    this.email,
    this.mobile,
    this.username,
    this.stateId,
    this.state,
    this.block,
    this.building,
    this.street,
    this.avenue,
    this.floor,
    this.flat,
    this.automatedNumber,
    this.additions,
    this.city,
    this.country,});

  Address.fromJson(dynamic json) {
    id = json['id'];
    email = json['email'];
    mobile = json['mobile'];
    username = json['username'];
    stateId = json['state_id'];
    state = json['state'];
    block = json['block'];
    building = json['building'];
    street = json['street'];
    avenue = json['avenue'];
    floor = json['floor'];
    flat = json['flat'];
    automatedNumber = json['automated_number'];
    additions = json['additions'];
    city = json['city'] != null ? City.fromJson(json['city']) : null;
    country = json['country'] != null ? Country.fromJson(json['country']) : null;
  }
  num? id;
  String? email;
  String? mobile;
  String? username;
  dynamic stateId;
  String? state;
  String? block;
  String? building;
  String? street;
  String? avenue;
  String? floor;
  String? flat;
  dynamic automatedNumber;
  dynamic additions;
  City? city;
  Country? country;
  Address copyWith({  num? id,
    String? email,
    String? mobile,
    String? username,
    String? stateId,
    String? state,
    String? block,
    String? building,
    String? street,
    String? avenue,
    String? floor,
    String? flat,
    dynamic automatedNumber,
    dynamic additions,
    City? city,
    Country? country,
  }) => Address(  id: id ?? this.id,
    email: email ?? this.email,
    mobile: mobile ?? this.mobile,
    username: username ?? this.username,
    stateId: stateId ?? this.stateId,
    state: state ?? this.state,
    block: block ?? this.block,
    building: building ?? this.building,
    street: street ?? this.street,
    avenue: avenue ?? this.avenue,
    floor: floor ?? this.floor,
    flat: flat ?? this.flat,
    automatedNumber: automatedNumber ?? this.automatedNumber,
    additions: additions ?? this.additions,
    city: city ?? this.city,
    country: country ?? this.country,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['email'] = email;
    map['mobile'] = mobile;
    map['username'] = username;
    map['state_id'] = stateId;
    map['state'] = state;
    map['block'] = block;
    map['building'] = building;
    map['street'] = street;
    map['avenue'] = avenue;
    map['floor'] = floor;
    map['flat'] = flat;
    map['automated_number'] = automatedNumber;
    map['additions'] = additions;
    if (city != null) {
      map['city'] = city?.toJson();
    }
    if (country != null) {
      map['country'] = country?.toJson();
    }
    return map;
  }

}

class Country {
  Country({
    this.id,
    this.title,});

  Country.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
  }
  num? id;
  String? title;
  Country copyWith({  num? id,
    String? title,
  }) => Country(  id: id ?? this.id,
    title: title ?? this.title,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['title'] = title;
    return map;
  }

}

class City {
  City({
    this.id,
    this.title,});

  City.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
  }
  num? id;
  String? title;
  City copyWith({  num? id,
    String? title,
  }) => City(  id: id ?? this.id,
    title: title ?? this.title,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['title'] = title;
    return map;
  }

}

class OrderProduct {
  OrderProduct({
    this.sellingPrice,
    this.qty,
    this.total,
    this.notes,
    this.title,
    this.image,
    this.sku,
    // this.addons,
  });

  OrderProduct.fromJson(dynamic json) {
    sellingPrice = json['selling_price'];
    qty = json['qty'];
    total = json['total'];
    notes = json['notes'];
    title = json['title'];
    image = json['image'];
    sku = json['sku'];
    // if (json['addons'] != null) {
    //   addons = [];
    //   json['addons'].forEach((v) {
    //     addons?.add(Dynamic.fromJson(v));
    //   });
    // }
  }
  String? sellingPrice;
  dynamic qty;
  String? total;
  dynamic notes;
  String? title;
  String? image;
  String? sku;
  List<dynamic>? addons;
  OrderProduct copyWith({  String? sellingPrice,
    String? qty,
    String? total,
    dynamic notes,
    String? title,
    String? image,
    String? sku,
    // List<dynamic>? addons,
  }) => OrderProduct(  sellingPrice: sellingPrice ?? this.sellingPrice,
    qty: qty ?? this.qty,
    total: total ?? this.total,
    notes: notes ?? this.notes,
    title: title ?? this.title,
    image: image ?? this.image,
    sku: sku ?? this.sku,
    // addons: addons ?? this.addons,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['selling_price'] = sellingPrice;
    map['qty'] = qty;
    map['total'] = total;
    map['notes'] = notes;
    map['title'] = title;
    map['image'] = image;
    map['sku'] = sku;
    // if (addons != null) {
    //   map['addons'] = addons?.map((v) => v.toJson()).toList();
    // }
    return map;
  }

}

class OrderStatus {
  OrderStatus({
    this.flag,
    this.title,});

  OrderStatus.fromJson(dynamic json) {
    flag = json['flag'];
    title = json['title'];
  }
  String? flag;
  String? title;
  OrderStatus copyWith({  String? flag,
    String? title,
  }) => OrderStatus(  flag: flag ?? this.flag,
    title: title ?? this.title,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['flag'] = flag;
    map['title'] = title;
    return map;
  }

}