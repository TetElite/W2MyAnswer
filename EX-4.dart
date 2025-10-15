enum DeliveryMethod {
  DELIVERY,
  PICKUP
}

class Product {
  final int _id;
  final String _name;
  final double _price;

  Product({required int id, required String name, required double price})
      : _id = id,
        _name = name,
        _price = price;

  int get id => _id;
  String get name => _name;
  double get price => _price;
}

class Customer {
  final int _id;
  final String _name;
  final String _email;

  Customer({required int id, required String name, required String email})
      : _id = id,
        _name = name,
        _email = email;

  int get id => _id;
  String get name => _name;
  String get email => _email;
}

class OrderItem {
  final Product product;
  final int quantity;

  OrderItem({required this.product, required this.quantity});

  double getTotal() {
    return product.price * quantity;
  }
}

class Order {
  final int _id;
  final Customer _customer;
  final List<OrderItem> _items;
  final DeliveryMethod _deliveryMethod;
  final String? _address;  // Nullable!

  Order({
    required int id,
    required Customer customer,
    required List<OrderItem> items,
    required DeliveryMethod deliveryMethod,
    String? address  // Optional, nullable
  })  : _id = id,
        _customer = customer,
        _items = items,
        _deliveryMethod = deliveryMethod,
        _address = address;

  // Getters
  int get id => _id;
  Customer get customer => _customer;
  List<OrderItem> get items => _items;
  DeliveryMethod get deliveryMethod => _deliveryMethod;
  String? get address => _address;

  // Calculate total amount
  double getTotalAmount() {
    double total = 0;
    for (var item in _items) {
      total += item.getTotal();
    }
    return total;
  }

  @override
  String toString() {
    String deliveryInfo = _deliveryMethod == DeliveryMethod.DELIVERY 
        ? 'Delivery to: $_address' 
        : 'Pickup at shop';
    return 'Order #$_id for ${_customer.name} - $deliveryInfo - Total: \$${getTotalAmount()}';
  }
}

void main() {
  // Create products
  var laptop = Product(id: 1, name: 'Laptop', price: 1000.0);
  var mouse = Product(id: 2, name: 'Mouse', price: 20.0);
  var keyboard = Product(id: 3, name: 'Keyboard', price: 50.0);

  // Create customer
  var customer1 = Customer(id: 1, name: 'Ronan', email: 'ronan@example.com');

  // Create order items
  var item1 = OrderItem(product: laptop, quantity: 2);  // 2 laptops
  var item2 = OrderItem(product: mouse, quantity: 3);   // 3 mice

  // Create delivery order
  var order1 = Order(
    id: 100,
    customer: customer1,
    items: [item1, item2],
    deliveryMethod: DeliveryMethod.DELIVERY,
    address: '123 Main St, Phnom Penh'
  );

  print(order1);
  print('Total: \$${order1.getTotalAmount()}');  // $2060

  // Create pickup order
  var item3 = OrderItem(product: keyboard, quantity: 1);
  var order2 = Order(
    id: 101,
    customer: customer1,
    items: [item3],
    deliveryMethod: DeliveryMethod.PICKUP
  );

  print(order2);
  print('Total: \$${order2.getTotalAmount()}');  // $50
}