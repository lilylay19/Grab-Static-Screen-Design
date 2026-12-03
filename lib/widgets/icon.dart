
import 'package:flutter/material.dart';

class ImageOrIcon extends StatelessWidget {
  final String? image;
  final IconData icon;
  final double size;
  final Color color;

  const ImageOrIcon({
    super.key,
    this.image,
    required this.icon,
    this.size = 35,
    this.color = const Color(0xFF008A55),
  });

  @override
  Widget build(BuildContext context) {
    if (image == null || image!.isEmpty) {
      return Icon(
        icon,
        size: size,
        color: color,
      );
    }

    return Image.asset(
      'assets/images/$image',
      width: size,
      height: size,
      fit: BoxFit.contain,

      errorBuilder: (context, error, stackTrace) {
        return Icon(
          icon,
          size: size,
          color: color,
        );
      },
    );
  }
}
