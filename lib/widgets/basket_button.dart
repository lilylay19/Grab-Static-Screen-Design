import 'package:flutter/material.dart';

class BasketButton extends StatelessWidget {
  const BasketButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 0,
      bottom: 20,

      child: Container(
        width: 58,
        height: 60,

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(12),
            bottomLeft: Radius.circular(12),
          ),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),

        child: Stack(
          alignment: Alignment.center,

          children: [
            const Icon(
              Icons.shopping_bag_outlined,
              size: 27,
              color: Colors.black54,
            ),

            Positioned(
              top: 10,
              right: 12,

              child: Container(
                width: 9,
                height: 9,

                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}