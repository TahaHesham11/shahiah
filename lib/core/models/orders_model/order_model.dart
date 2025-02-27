class OrdersResponse {
  final int? status;
  final String? message;
  final List<OrdersData>? data;

  OrdersResponse({this.status, this.message, this.data});

  factory OrdersResponse.fromJson(Map<String, dynamic> json) => OrdersResponse(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null ? [] : List<OrdersData>.from(json['data']!.map((x) => OrdersData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class OrdersData {
  final int? id;
  final String? orderId;
  final int? storeId;
  final int? userId;
  final int? deliveryId;
  final int? deliveryOptionId;
  final int? addressId;
  final dynamic couponId;
  final int? paymentMethodId;
  final String? status;
  final Address? address;
  final String? subtotal;
  final String? tax;
  final String? shipping;
  final String? discount;
  final String? total;
  final String? couponDiscount;
  final String? offerDiscount;
  final String? remainedCartDiscount;
  final String? note;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final dynamic cartReminderId;
  final List<Item>? items;
  final DeliveryOption? deliveryOption;
  final Transaction? transaction;
  final dynamic store;

  OrdersData({
    this.id,
    this.orderId,
    this.storeId,
    this.userId,
    this.deliveryId,
    this.deliveryOptionId,
    this.addressId,
    this.couponId,
    this.paymentMethodId,
    this.status,
    this.address,
    this.subtotal,
    this.tax,
    this.shipping,
    this.discount,
    this.total,
    this.couponDiscount,
    this.offerDiscount,
    this.remainedCartDiscount,
    this.note,
    this.createdAt,
    this.updatedAt,
    this.cartReminderId,
    this.items,
    this.deliveryOption,
    this.transaction,
    this.store,
  });

  factory OrdersData.fromJson(Map<String, dynamic> json) => OrdersData(
        id: json['id'],
        orderId: json['order_id'],
        storeId: json['store_id'],
        userId: json['user_id'],
        deliveryId: json['delivery_id'],
        deliveryOptionId: json['delivery_option_id'],
        addressId: json['address_id'],
        couponId: json['coupon_id'],
        paymentMethodId: json['payment_method_id'],
        status: json['status'],
        address: json['address'] == null ? null : Address.fromJson(json['address']),
        subtotal: json['subtotal'],
        tax: json['tax'],
        shipping: json['shipping'],
        discount: json['discount'],
        total: json['total'],
        couponDiscount: json['coupon_discount'],
        offerDiscount: json['offer_discount'],
        remainedCartDiscount: json['remained_cart_discount'],
        note: json['note'],
        createdAt: DateTime.parse(json['created_at']),
        updatedAt: DateTime.parse(json['updated_at']),
        cartReminderId: json['cart_reminder_id'],
        items: json['items'] == null ? [] : List<Item>.from(json['items']!.map((x) => Item.fromJson(x))),
        deliveryOption: json['delivery_option'] == null ? null : DeliveryOption.fromJson(json['delivery_option']),
        transaction: json['transaction'] == null ? null : Transaction.fromJson(json['transaction']),
        store: json['store'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'order_id': orderId,
        'store_id': storeId,
        'user_id': userId,
        'delivery_id': deliveryId,
        'delivery_option_id': deliveryOptionId,
        'address_id': addressId,
        'coupon_id': couponId,
        'payment_method_id': paymentMethodId,
        'status': status,
        'address': address?.toJson(),
        'subtotal': subtotal,
        'tax': tax,
        'shipping': shipping,
        'discount': discount,
        'total': total,
        'coupon_discount': couponDiscount,
        'offer_discount': offerDiscount,
        'remained_cart_discount': remainedCartDiscount,
        'note': note,
        'created_at': createdAt?.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String(),
        'cart_reminder_id': cartReminderId,
        'items': items == null ? [] : List<dynamic>.from(items!.map((x) => x.toJson())),
        'delivery_option': deliveryOption?.toJson(),
        'transaction': transaction?.toJson(),
        'store': store,
      };
}

class Address {
  final int? id;
  final String? title;
  final String? address;
  final String? phone;
  final String? latitude;
  final String? longitude;
  final String? city;
  final dynamic region;
  final dynamic district;
  final bool? isDefault;

  Address({
    this.id,
    this.title,
    this.address,
    this.phone,
    this.latitude,
    this.longitude,
    this.city,
    this.region,
    this.district,
    this.isDefault,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
        id: json['id'],
        title: json['title'],
        address: json['address'],
        phone: json['phone'],
        latitude: json['latitude'],
        longitude: json['longitude'],
        city: json['city'],
        region: json['region'],
        district: json['district'],
        isDefault: json['is_default'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'address': address,
        'phone': phone,
        'latitude': latitude,
        'longitude': longitude,
        'city': city,
        'region': region,
        'district': district,
        'is_default': isDefault,
      };
}

class DeliveryOption {
  final int? id;
  final Description? name;
  final Description? description;
  final int? price;
  final bool? isActive;
  final dynamic createdAt;
  final String? updatedAt;

  DeliveryOption({
    this.id,
    this.name,
    this.description,
    this.price,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory DeliveryOption.fromJson(Map<String, dynamic> json) => DeliveryOption(
        id: json['id'],
        name: json['name'] == null ? null : Description.fromJson(json['name']),
        description: json['description'] == null ? null : Description.fromJson(json['description']),
        price: json['price'],
        isActive: json['is_active'],
        createdAt: json['created_at'],
        updatedAt: json['updated_at'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name?.toJson(),
        'description': description?.toJson(),
        'price': price,
        'is_active': isActive,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}

class Description {
  final String? en;
  final String? ar;

  Description({
    this.en,
    this.ar,
  });

  factory Description.fromJson(Map<String, dynamic> json) => Description(
        en: json['en'],
        ar: json['ar'],
      );

  Map<String, dynamic> toJson() => {
        'en': en,
        'ar': ar,
      };
}

class Item {
  final int? id;
  final int? orderId;
  final int? productId;
  final int? productVariantId;
  final int? quantity;
  final String? unitPrice;
  final String? buyingPrice;
  final String? tax;
  final String? couponDiscount;
  final String? offerDiscount;
  final String? createdAt;
  final String? updatedAt;
  final Product? product;
  final Variant? productVariant;

  Item({
    this.id,
    this.orderId,
    this.productId,
    this.productVariantId,
    this.quantity,
    this.unitPrice,
    this.buyingPrice,
    this.tax,
    this.couponDiscount,
    this.offerDiscount,
    this.createdAt,
    this.updatedAt,
    this.product,
    this.productVariant,
  });

  factory Item.fromJson(Map<String, dynamic> json) => Item(
        id: json['id'],
        orderId: json['order_id'],
        productId: json['product_id'],
        productVariantId: json['product_variant_id'],
        quantity: json['quantity'],
        unitPrice: json['unit_price'],
        buyingPrice: json['buying_price'],
        tax: json['tax'],
        couponDiscount: json['coupon_discount'],
        offerDiscount: json['offer_discount'],
        createdAt: json['created_at'],
        updatedAt: json['updated_at'],
        product: json['product'] == null ? null : Product.fromJson(json['product']),
        productVariant: json['product_variant'] == null ? null : Variant.fromJson(json['product_variant']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'order_id': orderId,
        'product_id': productId,
        'product_variant_id': productVariantId,
        'quantity': quantity,
        'unit_price': unitPrice,
        'buying_price': buyingPrice,
        'tax': tax,
        'coupon_discount': couponDiscount,
        'offer_discount': offerDiscount,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'product': product?.toJson(),
        'product_variant': productVariant?.toJson(),
      };
}

class Product {
  final int? id;
  final String? name;
  final String? basePrice;
  final String? description;
  final String? descriptionWithoutHtml;
  final String? slug;
  final bool? hasVat;
  final bool? isActive;
  final bool? isFeatured;
  final int? brandId;
  final Brand? brand;
  final List<dynamic>? categories;
  final List<dynamic>? tags;
  final int? rating;
  final int? ratersCount;
  final int? totalOrders;
  final int? totalOrdersQuantity;
  final List<Image>? images;
  final String? coverImage;
  final String? coverImageThumbnail;
  final dynamic seoUrl;
  final dynamic seoTitle;
  final dynamic seoDescription;
  final String? createdAt;
  final String? updatedAt;
  final FirstOption? firstOption;
  final List<Variant>? variants;

  Product({
    this.id,
    this.name,
    this.basePrice,
    this.description,
    this.descriptionWithoutHtml,
    this.slug,
    this.hasVat,
    this.isActive,
    this.isFeatured,
    this.brandId,
    this.brand,
    this.categories,
    this.tags,
    this.rating,
    this.ratersCount,
    this.totalOrders,
    this.totalOrdersQuantity,
    this.images,
    this.coverImage,
    this.coverImageThumbnail,
    this.seoUrl,
    this.seoTitle,
    this.seoDescription,
    this.createdAt,
    this.updatedAt,
    this.firstOption,
    this.variants,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['id'],
        name: json['name'],
        basePrice: json['base_price'],
        description: json['description'],
        descriptionWithoutHtml: json['description_without_html'],
        slug: json['slug'],
        hasVat: json['has_vat'],
        isActive: json['is_active'],
        isFeatured: json['is_featured'],
        brandId: json['brand_id'],
        brand: json['brand'] == null ? null : Brand.fromJson(json['brand']),
        categories: json['categories'] == null ? [] : List<dynamic>.from(json['categories']!.map((x) => x)),
        tags: json['tags'] == null ? [] : List<dynamic>.from(json['tags']!.map((x) => x)),
        rating: json['rating'],
        ratersCount: json['raters_count'],
        totalOrders: json['total_orders'],
        totalOrdersQuantity: json['total_orders_quantity'],
        images: json['images'] == null ? [] : List<Image>.from(json['images']!.map((x) => Image.fromJson(x))),
        coverImage: json['cover_image'],
        coverImageThumbnail: json['cover_image_thumbnail'],
        seoUrl: json['seo_url'],
        seoTitle: json['seo_title'],
        seoDescription: json['seo_description'],
        createdAt: json['created_at'],
        updatedAt: json['updated_at'],
        firstOption: json['first_option'] == null ? null : FirstOption.fromJson(json['first_option']),
        variants: json['variants'] == null ? [] : List<Variant>.from(json['variants']!.map((x) => Variant.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'base_price': basePrice,
        'description': description,
        'description_without_html': descriptionWithoutHtml,
        'slug': slug,
        'has_vat': hasVat,
        'is_active': isActive,
        'is_featured': isFeatured,
        'brand_id': brandId,
        'brand': brand?.toJson(),
        'categories': categories == null ? [] : List<dynamic>.from(categories!.map((x) => x)),
        'tags': tags == null ? [] : List<dynamic>.from(tags!.map((x) => x)),
        'rating': rating,
        'raters_count': ratersCount,
        'total_orders': totalOrders,
        'total_orders_quantity': totalOrdersQuantity,
        'images': images == null ? [] : List<dynamic>.from(images!.map((x) => x.toJson())),
        'cover_image': coverImage,
        'cover_image_thumbnail': coverImageThumbnail,
        'seo_url': seoUrl,
        'seo_title': seoTitle,
        'seo_description': seoDescription,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'first_option': firstOption?.toJson(),
        'variants': variants == null ? [] : List<dynamic>.from(variants!.map((x) => x.toJson())),
      };
}

class Brand {
  final int? id;
  final String? name;
  final String? slug;
  final String? description;
  final String? image;
  final String? thumbnail;

  Brand({
    this.id,
    this.name,
    this.slug,
    this.description,
    this.image,
    this.thumbnail,
  });

  factory Brand.fromJson(Map<String, dynamic> json) => Brand(
        id: json['id'],
        name: json['name'],
        slug: json['slug'],
        description: json['description'],
        image: json['image'],
        thumbnail: json['thumbnail'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'slug': slug,
        'description': description,
        'image': image,
        'thumbnail': thumbnail,
      };
}

class FirstOption {
  final int? id;
  final String? value;
  final int? isColor;
  final List<Value>? values;

  FirstOption({
    this.id,
    this.value,
    this.isColor,
    this.values,
  });

  factory FirstOption.fromJson(Map<String, dynamic> json) => FirstOption(
        id: json['id'],
        value: json['value'],
        isColor: json['is_color'],
        values: json['values'] == null ? [] : List<Value>.from(json['values']!.map((x) => Value.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'value': value,
        'is_color': isColor,
        'values': values == null ? [] : List<dynamic>.from(values!.map((x) => x.toJson())),
      };
}

class Value {
  final int? id;
  final String? value;
  final String? color;

  Value({
    this.id,
    this.value,
    this.color,
  });

  factory Value.fromJson(Map<String, dynamic> json) => Value(
        id: json['id'],
        value: json['value'],
        color: json['color'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'value': value,
        'color': color,
      };
}

class Image {
  final int? id;
  final String? path;
  final String? thumbnail;
  final bool? cover;

  Image({
    this.id,
    this.path,
    this.thumbnail,
    this.cover,
  });

  factory Image.fromJson(Map<String, dynamic> json) => Image(
        id: json['id'],
        path: json['path'],
        thumbnail: json['thumbnail'],
        cover: json['cover'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'path': path,
        'thumbnail': thumbnail,
        'cover': cover,
      };
}

class Variant {
  final int? id;
  final bool? isDefault;
  final int? currentPrice;
  final String? price;
  final int? quantity;
  final String? costPrice;
  final dynamic discountedPrice;
  final dynamic discountEndDate;
  final String? sku;
  final String? barcode;
  final dynamic weight;
  final dynamic weightUnitId;
  final dynamic dimensions;
  final int? maxUserQuantity;
  final int? minNotifyQuantity;
  final List<Option>? options;

  Variant({
    this.id,
    this.isDefault,
    this.currentPrice,
    this.price,
    this.quantity,
    this.costPrice,
    this.discountedPrice,
    this.discountEndDate,
    this.sku,
    this.barcode,
    this.weight,
    this.weightUnitId,
    this.dimensions,
    this.maxUserQuantity,
    this.minNotifyQuantity,
    this.options,
  });

  factory Variant.fromJson(Map<String, dynamic> json) => Variant(
        id: json['id'],
        isDefault: json['is_default'],
        currentPrice: json['current_price'],
        price: json['price'],
        quantity: json['quantity'],
        costPrice: json['cost_price'],
        discountedPrice: json['discounted_price'],
        discountEndDate: json['discount_end_date'],
        sku: json['sku'],
        barcode: json['barcode'],
        weight: json['weight'],
        weightUnitId: json['weight_unit_id'],
        dimensions: json['dimensions'],
        maxUserQuantity: json['max_user_quantity'],
        minNotifyQuantity: json['min_notify_quantity'],
        options: json['options'] == null ? [] : List<Option>.from(json['options']!.map((x) => Option.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'is_default': isDefault,
        'current_price': currentPrice,
        'price': price,
        'quantity': quantity,
        'cost_price': costPrice,
        'discounted_price': discountedPrice,
        'discount_end_date': discountEndDate,
        'sku': sku,
        'barcode': barcode,
        'weight': weight,
        'weight_unit_id': weightUnitId,
        'dimensions': dimensions,
        'max_user_quantity': maxUserQuantity,
        'min_notify_quantity': minNotifyQuantity,
        'options': options == null ? [] : List<dynamic>.from(options!.map((x) => x.toJson())),
      };
}

class Option {
  final String? value;
  final String? option;
  final int? optionId;
  final int? valueId;
  final String? color;

  Option({
    this.value,
    this.option,
    this.optionId,
    this.valueId,
    this.color,
  });

  factory Option.fromJson(Map<String, dynamic> json) => Option(
        value: json['value'],
        option: json['option'],
        optionId: json['option_id'],
        valueId: json['value_id'],
        color: json['color'],
      );

  Map<String, dynamic> toJson() => {
        'value': value,
        'option': option,
        'option_id': optionId,
        'value_id': valueId,
        'color': color,
      };
}

class Transaction {
  final int? id;
  final int? orderId;
  final String? payerType;
  final int? payerId;
  final String? paymentMethod;
  final String? transactionStatus;
  final String? transactionId;
  final String? amount;
  final String? currency;
  final TransactionDetails? transactionDetails;
  final String? paidAt;
  final String? createdAt;
  final String? updatedAt;

  Transaction({
    this.id,
    this.orderId,
    this.payerType,
    this.payerId,
    this.paymentMethod,
    this.transactionStatus,
    this.transactionId,
    this.amount,
    this.currency,
    this.transactionDetails,
    this.paidAt,
    this.createdAt,
    this.updatedAt,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) => Transaction(
        id: json['id'],
        orderId: json['order_id'],
        payerType: json['payer_type'],
        payerId: json['payer_id'],
        paymentMethod: json['payment_method'],
        transactionStatus: json['transaction_status'],
        transactionId: json['transaction_id'],
        amount: json['amount'],
        currency: json['currency'],
        transactionDetails:
            json['transaction_details'] == null ? null : TransactionDetails.fromJson(json['transaction_details']),
        paidAt: json['paid_at'],
        createdAt: json['created_at'],
        updatedAt: json['updated_at'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'order_id': orderId,
        'payer_type': payerType,
        'payer_id': payerId,
        'payment_method': paymentMethod,
        'transaction_status': transactionStatus,
        'transaction_id': transactionId,
        'amount': amount,
        'currency': currency,
        'transaction_details': transactionDetails?.toJson(),
        'paid_at': paidAt,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}

class TransactionDetails {
  final String? invoiceUrl;
  final int? invoiceId;

  TransactionDetails({
    this.invoiceUrl,
    this.invoiceId,
  });

  factory TransactionDetails.fromJson(Map<String, dynamic> json) => TransactionDetails(
        invoiceUrl: json['invoiceURL'],
        invoiceId: json['invoiceId'],
      );

  Map<String, dynamic> toJson() => {
        'invoiceURL': invoiceUrl,
        'invoiceId': invoiceId,
      };
}
