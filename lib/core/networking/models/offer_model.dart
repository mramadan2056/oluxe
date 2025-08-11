import 'package:oluxe/core/networking/base/decodable.dart';

class OfferModel extends Decodable<OfferModel> {
  String? type;
  String? offerPrice;
  String? percentage;
  String? offerPercentagePrice;

  OfferModel({
    this.type,
    this.offerPrice,
    this.percentage,
    this.offerPercentagePrice,
  });

  OfferModel.fromJson(dynamic json) {
    type = json['type'];
    offerPrice = json['offer_price'];
    percentage = json['percentage'];
    offerPercentagePrice = json['offer_percentage_price'];
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'offer_price': offerPrice,
      'percentage': percentage,
      'offer_percentage_price': offerPercentagePrice,
    };
  }

  // Helper getters
  bool get isAmountType => type == 'amount';
  bool get isPercentageType => type == 'percentage';
  
  double? get offerPriceAsDouble {
    if (offerPrice == null) return null;
    return double.tryParse(offerPrice!);
  }
  
  double? get percentageAsDouble {
    if (percentage == null) return null;
    return double.tryParse(percentage!);
  }
  
  double? get offerPercentagePriceAsDouble {
    if (offerPercentagePrice == null) return null;
    return double.tryParse(offerPercentagePrice!);
  }

  @override
  OfferModel decode(data) {
    return OfferModel.fromJson(data);
  }
} 