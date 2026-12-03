import 'package:flutter/material.dart';
import '../core/colors.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primary,
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 12,
      ),

      child: Row(
        children: [
          const Icon(
            Icons.qr_code_scanner,
            color: Colors.white,
            size: 30,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Container(
              height: 46,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),

              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Search places',
                  hintStyle: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: Colors.black87,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 13,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(width: 10),

          Image.asset(
            'assets/images/gbadge.png',
            width: 38,
            height: 38,
            fit: BoxFit.contain,
          ),

          const SizedBox(width: 10),

          const CircleAvatar(
            radius: 19,
            backgroundColor: Colors.grey,
            child: Icon(
              Icons.person,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}