import '../../domain/entities/product_entity.dart';

class ProductModel {
  final int id;
  final String title;
  final int price;
  final int previousPrice;
  final int discount;
  final String imageUrl;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.previousPrice,
    required this.discount,
    required this.imageUrl,
  });

  // ساخت Model از JSON
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
    id: json['id'] ?? 0,
    title: json['title'] ?? '',
    price: json['price'] ?? 0,
    previousPrice: json['previousPrice'] ?? json['price'],
    discount: json['discount'] ?? 0,
    imageUrl: json['image'] ?? '',
  );
  }

  // تبدیل Model به Entity
  ProductEntity toEntity() {
    return ProductEntity(
      id: id,
      title: title,
      price: price,
      previousPrice: previousPrice,
      discount: discount,
      imageUrl: imageUrl,
    );
  }
}
