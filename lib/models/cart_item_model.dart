class CartItemModel {
  final int? id;
  final String name;
  final double price;
  final String imageUrl;
  int quantity;

  CartItemModel({
    this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    this.quantity = 1,
  });

  double get total => price * quantity;

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'price': price,
        'image_url': imageUrl,
        'quantity': quantity,
      };

  factory CartItemModel.fromMap(Map<String, dynamic> map) => CartItemModel(
        id: map['id'] as int?,
        name: map['name'] as String,
        price: map['price'] as double,
        imageUrl: map['image_url'] as String,
        quantity: map['quantity'] as int,
      );

  CartItemModel copyWith({int? id, String? name, double? price, String? imageUrl, int? quantity}) =>
      CartItemModel(
        id: id ?? this.id,
        name: name ?? this.name,
        price: price ?? this.price,
        imageUrl: imageUrl ?? this.imageUrl,
        quantity: quantity ?? this.quantity,
      );
}
