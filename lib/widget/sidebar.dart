import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  // route yang sedang aktif: 'home', 'task', 'friends', 'profile'
  final String currentRoute;

  const Sidebar({super.key, this.currentRoute = 'home'});

  Widget _menuItem({
    required String route,
    required String title,
    required IconData activeIcon,
    required IconData inactiveIcon,
    required VoidCallback onTap,
  }) {
    final bool isActive = currentRoute == route;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          children: [
            // Pill: putih kalau menu aktif
            Container(
              width: 66,
              height: 32,
              decoration: BoxDecoration(
                color: isActive ? Colors.white : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                isActive ? activeIcon : inactiveIcon,
                color: Colors.grey.shade600,
                size: 20,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Logo Flutter bawaan (tanpa file gambar)
          const Padding(
            padding: EdgeInsets.only(top: 30, bottom: 40),
            child: Column(
              children: [
                const FlutterLogo(size: 40),
                const SizedBox(height: 10),
                Text('hello world',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey,
                  ),
                )
              ],
            )
          ),

          _menuItem(
            route: 'home',
            title: 'Home',
            activeIcon: Icons.desktop_windows,
            inactiveIcon: Icons.desktop_windows_outlined,
            onTap: () {},
          ),
          _menuItem(
              route: 'dashboard',
              title: 'dashboard',
              activeIcon: Icons.dashboard,
              inactiveIcon: Icons.dashboard_outlined,
              onTap: () {},
          ),
          _menuItem(
            route: 'task',
            title: 'Task',
            activeIcon: Icons.view_in_ar,
            inactiveIcon: Icons.view_in_ar_outlined,
            onTap: () {},
          ),
          _menuItem(
            route: 'friends',
            title: 'Friends',
            activeIcon: Icons.favorite,
            inactiveIcon: Icons.favorite_border,
            onTap: () {},
          ),
          _menuItem(
            route: 'profile',
            title: 'Profile',
            activeIcon: Icons.person,
            inactiveIcon: Icons.person_outline,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}