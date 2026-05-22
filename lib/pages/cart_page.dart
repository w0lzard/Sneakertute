import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sneakertute/models/shoe.dart';

import '../components/cart_Item.dart';
import '../models/cart.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(
      builder: (context, value, child) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'My Cart',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24.5,
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white
                    : Colors.black,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(child: ListView.builder(itemCount: value.getUserCart().length, itemBuilder: (context, index) {
              Shoe individualShoe = value.getUserCart()[index];
              return CartItem(shoe: individualShoe);

            }))
          ],
        ),
      ),
    );
  }
}
