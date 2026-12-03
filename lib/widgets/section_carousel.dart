import 'package:flutter/material.dart';

class SectionCarousel extends StatelessWidget {
  const SectionCarousel({super.key});

  static const List<Map<String, String>> banners = [
    {
      'image': 'banner1.png',
      'title': 'Get a free GrabFood Locker at your building',
    },
    {
      'image': 'banner2.png',
      'title': 'Discover more exciting promotions',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 15),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 18),

            child: Row(
              children: [
                Text(
                  'Request Now',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(width: 8),

                Icon(
                  Icons.chevron_right,
                  size: 25,
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),

          SizedBox(
            height: 235,

            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: banners.length,

              itemBuilder: (context, index) {
                final banner = banners[index];

                return Container(
                  width: MediaQuery.of(context).size.width * 0.87,

                  margin: EdgeInsets.only(
                    left: index == 0 ? 18 : 10,
                    right: 5,
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(18),

                        child: Image.asset(
                          'assets/images/${banner['image']}',
                          height: 190,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        banner['title']!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,

                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}