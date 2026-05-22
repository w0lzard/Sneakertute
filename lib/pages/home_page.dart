import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sneakertute/components/bottom_nav_bar.dart';
import 'package:sneakertute/pages/shop_page.dart';
import 'package:sneakertute/themes/theme_provider.dart';

import 'cart_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void navigateBottomBar(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<Widget> _pages = [const ShopPage(), const CartPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      bottomNavigationBar: MyBottomNavBar(
        onTabChange: (index) => navigateBottomBar(index),
      ),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
            icon: Icon(
              Icons.menu,
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : Colors.black,
            ),
          ),
        ),
      ),
      drawer: Drawer(
        backgroundColor: Colors.grey[900],
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                DrawerHeader(
                  child: Image.asset(
                    'lib/images/Nike-Logo.png',
                    color: Colors.white,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Divider(color: Colors.grey[800]),
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 25.0),
                  child: ListTile(
                    leading: Icon(Icons.home, color: Colors.white),
                    title: Text('Home', style: TextStyle(color: Colors.white)),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 25.0),
                  child: ListTile(
                    leading: Icon(Icons.info, color: Colors.white),
                    title: Text('About', style: TextStyle(color: Colors.white)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 25.0),
                  child: Consumer<ThemeProvider>(
                    builder: (context, themeProvider, child) {
                      bool isDark = themeProvider.isDarkMode(context);
                      return ListTile(
                        leading: Icon(
                          isDark ? Icons.dark_mode : Icons.light_mode,
                          color: Colors.white,
                        ),
                        title: Text(
                          themeProvider.themeMode == ThemeMode.system
                              ? 'System Theme'
                              : (isDark ? 'Dark Mode' : 'Light Mode'),
                          style: const TextStyle(color: Colors.white),
                        ),
                        trailing: PopupMenuButton<ThemeMode>(
                          icon: const Icon(Icons.settings, color: Colors.white),
                          onSelected: (ThemeMode mode) => themeProvider.setThemeMode(mode),
                          itemBuilder: (BuildContext context) => <PopupMenuEntry<ThemeMode>>[
                            const PopupMenuItem<ThemeMode>(
                              value: ThemeMode.system,
                              child: Text('System'),
                            ),
                            const PopupMenuItem<ThemeMode>(
                              value: ThemeMode.light,
                              child: Text('Light'),
                            ),
                            const PopupMenuItem<ThemeMode>(
                              value: ThemeMode.dark,
                              child: Text('Dark'),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            const Padding(
              padding: EdgeInsets.only(left: 25.0, bottom: 25),
              child: ListTile(
                leading: Icon(Icons.logout, color: Colors.white),
                title: Text('Logout', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
      body: _pages[_selectedIndex],
    );
  }
}
