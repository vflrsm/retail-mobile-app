import 'package:flutter/material.dart';

const _collections = [
  {'image': 'assets/carousel-sandals-collection.webp', 'label': 'SANDALS'},
  {'image': 'assets/carousel-heels-collection.jpg', 'label': 'HEELS'},
  {'image': 'assets/carousel-flat-collection.webp', 'label': 'FLATS'},
  {'image': 'assets/carousel-accesorios-collection.webp', 'label': 'ACCESSORIES'},
];

class CollectionCarousel extends StatelessWidget {
  const CollectionCarousel({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _collections.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final item = _collections[index];
          return GestureDetector(
            onTap: () {},
            child: SizedBox(
              width: 140,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    item['image']!,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Color(0x88000000)],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 12,
                    left: 0,
                    right: 0,
                    child: Text(
                      item['label']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
