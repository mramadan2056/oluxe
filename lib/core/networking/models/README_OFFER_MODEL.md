# نموذج العرض الجديد (OfferModel)

## نظرة عامة

تم إضافة نموذج `OfferModel` جديد لمعالجة بيانات العروض والخصومات في التطبيق. هذا النموذج يحل محل الحقول المباشرة في `ProductModel` ويوفر هيكل أكثر تنظيماً ومرونة.

## الملفات المحدثة

### 1. `lib/core/networking/models/offer_model.dart` (جديد)
```dart
class OfferModel extends Decodable<OfferModel> {
  String? type;           // نوع العرض: 'amount' أو 'percentage'
  String? offerPrice;      // السعر الأصلي في حالة العرض
  String? percentage;      // نسبة الخصم
  String? offerPercentagePrice; // السعر بعد الخصم في حالة النسبة المئوية
}
```

### 2. `lib/core/networking/models/service_product_model.dart` (محدث)
- حذف `originalPrice` و `discountPercentage` المباشرة
- إضافة `OfferModel? offer` 
- إضافة getters جديدة:
  - `originalPrice` - يحصل على السعر الأصلي من العرض
  - `discountedPrice` - يحصل على السعر الحالي
  - `discountPercentage` - يحسب نسبة الخصم
  - `hasDiscount` - يتحقق من وجود خصم

### 3. `lib/core/widgets/price_display_widget.dart` (محدث)
- دعم `ProductModel` كمعامل مباشر
- تحسين المنطق لاستخدام النموذج الجديد
- إضافة helper methods للتعامل مع البيانات

## هيكل البيانات الجديد

### نموذج العرض (Offer)
```json
{
  "offer": {
    "type": "amount",
    "offer_price": "50.000",
    "percentage": "33.333",
    "offer_percentage_price": null
  }
}
```

### أنواع العروض

#### 1. عرض مبلغ ثابت (amount)
```json
{
  "type": "amount",
  "offer_price": "100.000",    // السعر الأصلي
  "percentage": "25.0",        // نسبة الخصم المحسوبة
  "offer_percentage_price": null
}
```

#### 2. عرض نسبة مئوية (percentage)
```json
{
  "type": "percentage",
  "offer_price": null,
  "percentage": "25.0",        // نسبة الخصم
  "offer_percentage_price": "75.000"  // السعر بعد الخصم
}
```

## الاستخدام

### في ProductModel
```dart
final product = ProductModel.fromJson(jsonData);

// الحصول على الأسعار
String originalPrice = product.originalPrice;
String discountedPrice = product.discountedPrice;
double discountPercentage = product.discountPercentage;
bool hasDiscount = product.hasDiscount;
```

### في PriceDisplayWidget
```dart
// استخدام مع ProductModel
PriceDisplayWidget(
  product: product,
  width: 200.w,
  height: 24.h,
)

// استخدام مع قيم مباشرة
PriceDisplayWidget(
  originalPrice: 100,
  discountedPrice: 75,
  showDiscount: true,
  width: 200.w,
  height: 24.h,
)
```

## المزايا

1. **تنظيم أفضل**: فصل بيانات العرض عن بيانات المنتج الأساسية
2. **مرونة أكبر**: دعم أنواع مختلفة من العروض
3. **كود أنظف**: إزالة التكرار وتحسين قابلية الصيانة
4. **دعم أفضل للخصومات**: معالجة أفضل لحالات الخصم المختلفة
5. **توافق مع الباك إند**: هيكل بيانات يتوافق مع API

## التحديثات المطلوبة

### في الملفات الأخرى
- ✅ `product_card.dart` - محدث
- ✅ `service_details_screen.dart` - محدث  
- ✅ `cart_item_widget.dart` - محدث
- ✅ `price_display_widget.dart` - محدث

### اختبار النموذج
يمكن استخدام `OfferModelTest` لاختبار النموذج الجديد:
```dart
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => const OfferModelTest()),
);
```

## ملاحظات مهمة

1. **التوافق مع الباك إند**: تأكد من أن الباك إند يرسل البيانات بالهيكل الجديد
2. **الترقية**: المنتجات الموجودة بدون عرض ستعمل بشكل طبيعي
3. **الأداء**: النموذج الجديد أكثر كفاءة في معالجة البيانات
4. **التوسع**: يمكن إضافة أنواع عروض جديدة بسهولة

## مثال على الاستخدام الكامل

```dart
// بيانات من الباك إند
final jsonData = {
  'id': 1,
  'title': 'منتج مع عرض',
  'price': '75.000',
  'offer': {
    'type': 'amount',
    'offer_price': '100.000',
    'percentage': '25.0',
    'offer_percentage_price': null
  }
};

// إنشاء المنتج
final product = ProductModel.fromJson(jsonData);

// عرض السعر
PriceDisplayWidget(product: product)
// النتيجة: 75 د.ك / 100 د.ك (مع خط في الوسط)
``` 