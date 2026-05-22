import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class MyBottomNavBar extends StatelessWidget {
  void Function(int)? onTabChange;
  MyBottomNavBar({super.key, required this.onTabChange});

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: EdgeInsets.symmetric(vertical: 25),
      child: GNav(
          color: isDark ? Colors.grey[600] : Colors.grey[400],
          activeColor: isDark ? Colors.white : Colors.grey.shade900,
          tabActiveBorder: Border.all(color: isDark ? Colors.grey[800]! : Colors.white),
          tabBackgroundColor: isDark ? Colors.grey[900]! : Colors.grey.shade100,
          mainAxisAlignment: MainAxisAlignment.center,
          tabBorderRadius: 35,
          onTabChange: (value) => onTabChange!(value),
          tabs: const [
        GButton(icon: Icons.home, text: 'Shop'),
        GButton(icon: Icons.shopping_bag_rounded, text: 'Cart'),
      ]),
    );
  }
}
