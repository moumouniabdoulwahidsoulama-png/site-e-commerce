import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CheckoutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Commande')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Total à payer : ${cart.totalAmount.toStringAsFixed(2)} €'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                cart.clearCart();
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text('Merci !'),
                    content: Text('Votre commande a été simulée.'),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.popUntil(ctx, (route) => route.isFirst);
                        },
                        child: Text('OK'),
                      ),
                    ],
                  ),
                );
              },
              child: Text('Confirmer la commande'),
            ),
          ],
        ),
      ),
    );
  }
}