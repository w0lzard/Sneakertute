import 'package:flutter/widgets.dart';
import 'package:sneakertute/models/shoe.dart';

class Cart extends ChangeNotifier{
  List<Shoe> shoeShop = [
    Shoe(
      name: 'AirJordans',
      price: '240',
      description: 'Something',
      imagePath: 'lib/images/jordans.png',
    ),
    Shoe(
      name: 'Air Force One',
      price: '500',
      description: 'Nothing',
      imagePath: 'lib/images/jordans.png',
    ),
    Shoe(
      name: 'Zoom Freak',
      price: '220',
      description: 'Anything',
      imagePath: 'lib/images/jordans.png',
    ),
    Shoe(
      name: 'KD Treys',
      price: '150',
      description: 'description',
      imagePath: 'lib/images/jordans.png',
    ),
  ];
  List<Shoe> userCart = [];

  List<Shoe> getShoeList() {
    return shoeShop;
  }

  List<Shoe> getUserCart() {
    return userCart;
  }

  void addItemToCart(Shoe shoe) {
    userCart.add(shoe);
    notifyListeners();
  }

  void removeItemfromCart(Shoe shoe) {
    userCart.remove(shoe);
    notifyListeners();
  }
}
