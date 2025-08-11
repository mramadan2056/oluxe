 
import 'package:oluxe/core/networking/base/decodable.dart';
import 'package:oluxe/core/networking/models/offer_model.dart';

class ProductModel extends Decodable<ProductModel> {
  int? id;
  String? title;
  String? description;
  String? price;
  String? type;
  String? mainImage;
  List<String>? images;
  OfferModel? offer;

  ProductModel({
    this.id,
    this.title,
    this.description,
    this.price,
    this.type,
    this.mainImage,
    this.images,
    this.offer,
  });

  ProductModel.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    price = json['price'];
    type = json['type'];
    mainImage = json['main_image'];
    
    // Parse offer if it exists
    if (json['offer'] != null) {
      offer = OfferModel.fromJson(json['offer']);
    }
    
    if (json['images'] != null) {
      images = [];
      json['images'].forEach((v) {
        images!.add(v.toString());
      });
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'type': type,
      'main_image': mainImage,
      'images': images,
      'offer': offer?.toJson(),
    };
  }

  bool get isService => type == 'service';
  bool get isProduct => type == 'product';
  bool get hasOffer => offer != null;
  
  // Check if product has discount - depends on offer existence
  bool get hasDiscount => offer != null;
  
  // Get original price from offer or fallback to current price
  String get originalPrice {
  
    return price ?? '0';
  }
  
  // Get discounted price (current price)
  String get discountedPrice {
    return offer?.offerPrice ?? '0';
  }
  
  // Calculate discount percentage from offer
  double get discountPercentage {
    if (!hasOffer) return 0;
    
    if (offer!.isPercentageType && offer!.percentageAsDouble != null) {
      return offer!.percentageAsDouble!;
    }
    
    // Calculate from amount type
    if (offer!.isAmountType) {
      final original = double.tryParse(originalPrice) ?? 0;
      final current = double.tryParse(discountedPrice) ?? 0;
      if (original > 0 && current < original) {
        return ((original - current) / original) * 100;
      }
    }
    
    return 0;
  }

  @override
  ProductModel decode(data) {
    return ProductModel.fromJson(data);
  }
}
