class MenuItem {
  final int id;
  final String name;
  final double price;

  MenuItem({required this.id, required this.name, required this.price});
}

class Restaurant {
  final int id;
  final String name;
  final double deliveryFeePerKm;
  final double baseFee;
  final List<MenuItem> items;

  Restaurant({
    required this.id,
    required this.name,
    required this.deliveryFeePerKm,
    required this.baseFee,
    required this.items,
  });
}

class CartItem {
  final MenuItem menuItem;
  final int quantity;

  CartItem({required this.menuItem, required this.quantity});
}

class Order {
  final String id;
  final String restaurantName;
  final List<CartItem> items;
  final double totalAmount;
  final double deliveryFee;
  final String status;

  Order({
    required this.id,
    required this.restaurantName,
    required this.items,
    required this.totalAmount,
    required this.deliveryFee,
    required this.status,
  });
}
