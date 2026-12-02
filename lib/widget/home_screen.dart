import 'package:flutter/material.dart';
import 'sidebar.dart';
import 'header.dart';
import 'footer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade100,
      body: Row(
        children: [
          // Sidebar kiri
          const Expanded(
            flex: 2,
            child: Sidebar(currentRoute: 'home'),
          ),

          // Area kanan: header + konten
          Expanded(
            flex: 13,
            child: Column(
              children: [
                const Header(),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(40),
                      ),
                    ),
                  ),
                ),
                const Footer()
              ],
            ),
          ),
        ],
      ),
    );
  }
}