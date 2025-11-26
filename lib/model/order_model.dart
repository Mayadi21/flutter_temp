class OrderModel {
  final int id;
  final String merchant_name;
  final String category;
  final String image_url;
  final double price;
  final int item_count;
  final String status;

  int? rating;

  OrderModel({
    required this.id,
    required this.merchant_name,
    required this.category,
    required this.image_url,
    required this.price,
    required this.item_count,
    required this.status,
    this.rating,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      merchant_name: json['merchant_name'],
      category: json['category'],
      image_url: json['image_url'],
      price: double.parse(json['price'].toString()),
      item_count: json['item_count'],
      status: json['status'],
      rating: json['rating'],
    );
  }
}
