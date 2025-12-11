class ProductEntity {

final int id;
  final String title;
  final int price;
  final int discount;
  final int previousPrice;
  final String imageUrl;

  const ProductEntity( {
    required this.discount, 
    required this.previousPrice,
    required this.id,
    required this.title,
    required this.price,
    required this.imageUrl,
  });
}