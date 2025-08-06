class InventoryItem {
  final String id;
  final String name;
  final String vendor;
  final int quantity;
  final int threshold;
  final double price;

  InventoryItem({
    required this.id,
    required this.name,
    required this.vendor,
    required this.quantity,
    required this.threshold,
    required this.price,
  });

  factory InventoryItem.fromMap(String id, Map<String, dynamic> map) {
    return InventoryItem(
      id: id,
      name: map['name'] ?? '',
      vendor: map['vendor'] ?? '',
      quantity: map['quantity'] ?? 0,
      threshold: map['threshold'] ?? 0,
      price: (map['price'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'vendor': vendor,
      'quantity': quantity,
      'threshold': threshold,
      'price': price,
    };
  }
}
