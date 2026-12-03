
import 'package:flutter/material.dart';

class ServiceGrid extends StatelessWidget {
  const ServiceGrid({super.key});

  static const List<Map<String, dynamic>> services = [
    {
      'name': 'Food',
      'image': 'food.png',
      'icon': Icons.restaurant,
    },
    {
      'name': 'Express',
      'image': 'express.png',
      'icon': Icons.local_shipping,
    },
    {
      'name': 'Mart',
      'image': null,
      'icon': Icons.shopping_basket,
    },
    {
      'name': 'Nham24',
      'image': null,
      'icon': Icons.local_hospital,
    },
    {
      'name': 'Car',
      'image': 'car.png',
      'icon': Icons.directions_car,
    },
    {
      'name': 'Transport',
      'image': null,
      'icon': Icons.directions_bus,
    },
    {
      'name': 'Mall',
      'image': 'mall.png',
      'icon': Icons.shopping_bag,
    },
    {
      'name': 'GoNow',
      'image': 'gonow.png',
      'icon': Icons.location_on,
    },
    {
      'name': 'Ride later',
      'image': null,
      'icon': Icons.access_time,
    },
    {
      'name': 'TukTuk',
      'image': 'tuktuk.png',
      'icon': Icons.electric_rickshaw,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 12,
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: services.length,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 5,
          mainAxisExtent: 90,
        ),
        itemBuilder: (context, index) {
          final service = services[index];

          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (service['image'] != null)
                Image.asset(
                  'assets/images/${service['image']}',
                  width: 42,
                  height: 42,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      service['icon'] as IconData,
                      size: 38,
                      color: const Color(0xFF008A55),
                    );
                  },
                )
              else
                Icon(
                  service['icon'] as IconData,
                  size: 38,
                  color: const Color(0xFF008A55),
                ),
              const SizedBox(height: 6),
              Text(
                service['name'] as String,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black87,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
