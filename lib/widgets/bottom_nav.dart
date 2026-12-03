
import 'package:flutter/material.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int selectedIndex = 0;

  final List<Map<String, dynamic>> items = [
    {
      'name': 'Home',
      'icon': Icons.home_rounded,
    },
    {
      'name': 'Moments',
      'icon': Icons.explore_outlined,
    },
    {
      'name': 'Payment',
      'icon': Icons.account_balance_wallet_outlined,
    },
    {
      'name': 'Activity',
      'icon': Icons.history_rounded,
    },
    {
      'name': 'Messages',
      'icon': Icons.chat_bubble_outline_rounded,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: Colors.grey.shade200,
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 65,
          child: Row(
            children: List.generate(items.length, (index) {
              final isSelected = selectedIndex == index;

              return Expanded(
                child: InkWell(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        items[index]['icon'] as IconData,
                        size: 24,
                        color: isSelected
                            ? const Color(0xFF008A55)
                            : Colors.grey.shade500,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        items[index]['name'],
                        style: TextStyle(
                          fontSize: 11,
                          color: isSelected
                              ? const Color(0xFF008A55)
                              : Colors.grey.shade500,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
