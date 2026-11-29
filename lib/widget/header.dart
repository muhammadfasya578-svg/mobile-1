import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Row(
        children: [
          // Judul & subjudul
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Task Management',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade600,
                ),
              ),
              Text(
                'Manage task made easy with friends',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),

          const Spacer(),

          // Search bar
          SizedBox(
            width: 380,
            height: 40,
            child: TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: 'Search',
                hintStyle: const TextStyle(fontSize: 13),
                prefixIcon: const Icon(Icons.search, size: 18),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(37),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          const SizedBox(width: 30),

          // Notifikasi
          Icon(Icons.notifications, color: Colors.grey.shade600, size: 20),

          const SizedBox(width: 20),

          // Sign Out
          GestureDetector(
            onTap: () {
              Get.defaultDialog(
                title: 'Sign Out',
                content: const Text('Are you sure want to sign out?'),
                textCancel: 'Cancel',
                textConfirm: 'Sign Out',
                onConfirm: () {
                  Get.back();
                },
              );
            },
            child: Row(
              children: [
                Text(
                  'Sign Out',
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
                const SizedBox(width: 5),
                Icon(Icons.logout_outlined,
                    size: 18, color: Colors.grey.shade600),
              ],
            ),
          ),
        ],
      ),
    );
  }
}