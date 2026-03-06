import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../models/cart_item.dart';

class CartItemCard extends StatelessWidget {
  final CartItem cartItem;

  const CartItemCard({required this.cartItem});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context, listen: false);

    return Card(
      child: ListTile(
        leading: Image.network(cartItem.product.imageUrl, width: 50, fit: BoxFit.cover),
        title: Text(cartItem.product.name),
        subtitle: Text('${cartItem.product.price} €  x ${cartItem.quantity}'),
        trailing: IconButton(
          icon: Icon(Icons.delete),
          onPressed: () => cart.removeItem(cartItem.product.id),
        ),
      ),
    );
  }
}