# نموذج العرض الجديد (OfferModel) - محدث ومُصلح

## ✅ التحديثات المكتملة

### 1. إنشاء OfferModel
```dart
class OfferModel extends Decodable<OfferModel> {
  String? type;           // 'amount' أو 'percentage'
  String? offerPrice;      // السعر الأصلي
  String? percentage;      // نسبة الخصم
  String? offerPercentagePrice; // السعر بعد الخصم
}
```

### 2. تحديث ProductModel
- ✅ حذف `originalPrice` المباشر
- ✅ إضافة `OfferModel? offer`
- ✅ إضافة getters جديدة:
  - `originalPrice` - يحصل على السعر الأصلي من العرض
  - `discountedPrice` - يحصل على السعر الحالي
  - `discountPercentage` - يحسب نسبة الخصم
  - `hasDiscount` - يتحقق من وجود خصم

### 3. تحديث PriceDisplayWidget
- ✅ دعم `ProductModel` كمعامل مباشر
- ✅ إزالة `fontFamily: 'Zain'` المفقودة
- ✅ تحسين المنطق لاستخدام النموذج الجديد

### 4. تحديث الملفات الأخرى
- ✅ `product_card.dart` - محدث
- ✅ `service_details_screen.dart` - محدث
- ✅ `cart_item_widget.dart` - محدث
- ✅ `home_controller.dart` - محدث مع import صحيح

## 🔧 كيفية الاستخدام

### إنشاء عرض جديد
```dart
// عرض مبلغ ثابت
final offer = OfferModel(
  type: 'amount',
  offerPrice: '100.000',
  percentage: '25.0',
  offerPercentagePrice: null,
);

// عرض نسبة مئوية
final percentageOffer = OfferModel(
  type: 'percentage',
  offerPrice: null,
  percentage: '30.0',
  offerPercentagePrice: '70.000',
);
```

### إنشاء منتج مع عرض
```dart
final product = ProductModel(
  id: 1,
  title: 'منتج مع عرض',
  price: '75.000',
  offer: offer,
);
```

### عرض السعر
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

## 📊 هيكل البيانات من الباك إند

### عرض مبلغ ثابت
```json
{
  "offer": {
    "type": "amount",
    "offer_price": "100.000",
    "percentage": "25.0",
    "offer_percentage_price": null
  }
}
```

### عرض نسبة مئوية
```json
{
  "offer": {
    "type": "percentage",
    "offer_price": null,
    "percentage": "30.0",
    "offer_percentage_price": "70.000"
  }
}
```

## 🧪 اختبار النموذج

يمكن استخدام `OfferTest` لاختبار النموذج:
```dart
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => const OfferTest()),
);
```

## ✅ النتائج المتوقعة

### مع عرض مبلغ ثابت
- السعر الأصلي: 100.000 د.ك
- السعر الحالي: 75.000 د.ك
- نسبة الخصم: 25.0%
- العرض: **75 د.ك / 100 د.ك** (مع خط في الوسط)

### بدون عرض
- السعر: 100.000 د.ك
- العرض: **100 د.ك**

## 🔍 المزايا

1. **تنظيم أفضل**: فصل بيانات العرض عن بيانات المنتج
2. **مرونة أكبر**: دعم أنواع مختلفة من العروض
3. **كود أنظف**: إزالة التكرار وتحسين الصيانة
4. **دعم أفضل للخصومات**: معالجة أفضل لحالات الخصم
5. **توافق مع الباك إند**: هيكل بيانات يتوافق مع API

## 🚀 الاستخدام في التطبيق

### في product_card.dart
```dart
Widget _buildPricingSection() {
  return Align(
    alignment: Alignment.centerRight,
    child: PriceDisplayWidget(
      product: product,
      width: 130.w,
      height: 18.h,
    ),
  );
}
```

### في service_details_screen.dart
```dart
Widget _buildPriceSection() {
  return PriceDisplayWidget(
    product: product,
    width: 200.w,
    height: 24.h,
  );
}
```

### في cart_item_widget.dart
```dart
PriceDisplayWidget(
  originalPrice: _parsePrice(cartItem.originalPrice),
  discountedPrice: cartItem.hasDiscount ? _parsePrice(cartItem.price) : null,
  showDiscount: cartItem.hasDiscount ?? false,
  width: 120.w,
  height: 18.h,
)
```

## ✅ الحالة النهائية

- ✅ جميع الأخطاء مُصلحة
- ✅ النموذج يعمل مع OfferModel
- ✅ PriceDisplayWidget محدث
- ✅ جميع الملفات متوافقة
- ✅ الكود نظيف ومنظم 