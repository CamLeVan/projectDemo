import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../providers/orders_provider.dart';
import '../models/order.dart';
import '../services/notification_service.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({Key? key}) : super(key: key);

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  bool _isProcessing = false;

  void _placeOrder(CartProvider cart) async {
    setState(() {
      _isProcessing = true;
    });

    final subTotal = cart.totalAmount;
    final tax = subTotal * 0.1;
    final shipping = 5.0;

    final order = Order(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      amount: subTotal + tax + shipping,
      products: cart.items.values.toList(),
      dateTime: DateTime.now(),
    );

    await Provider.of<OrdersProvider>(context, listen: false).addOrder(order);

    cart.clearCart();

    // Trigger a real system notification
    await NotificationService.instance.showOrderSuccessNotification(
      title: 'EcoShop 🛒',
      body: 'Order #${order.id} placed! Total: \$${order.amount.toStringAsFixed(2)}',
    );

    setState(() {
      _isProcessing = false;
    });

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Order Placed! Saved to SQLite!'),
        backgroundColor: Colors.green,
      ),
    );
    Navigator.of(
      context,
    ).popUntil((route) => route.settings.name == '/products');
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final subTotal = cart.totalAmount;
    final tax = subTotal * 0.1;
    final shipping = 5.0;
    final total = subTotal + tax + shipping;

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout Billing')),
      body: cart.itemCount == 0
          ? const Center(child: Text('Your Cart is Empty'))
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Order Breakdown',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const Divider(),
                  ListTile(
                    title: const Text('Subtotal'),
                    trailing: Text('\$${subTotal.toStringAsFixed(2)}'),
                  ),
                  ListTile(
                    title: const Text('VAT (10%)'),
                    trailing: Text('\$${tax.toStringAsFixed(2)}'),
                  ),
                  ListTile(
                    title: const Text('Shipping'),
                    trailing: Text('\$${shipping.toStringAsFixed(2)}'),
                  ),
                  const Divider(thickness: 2),
                  ListTile(
                    title: const Text(
                      'TOTAL',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    trailing: Text(
                      '\$${total.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ),
                  const Spacer(),
                  _isProcessing
                      ? const Center(child: CircularProgressIndicator())
                      : ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 50),
                          ),
                          onPressed: () => _placeOrder(cart),
                          child: const Text('CONFIRM & PAY'),
                        ),
                ],
              ),
            ),
    );
  }
}
