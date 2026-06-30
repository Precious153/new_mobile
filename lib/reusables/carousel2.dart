import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class Carousel2 extends StatelessWidget {
  const Carousel2({super.key});

  @override
  Widget build(BuildContext context) {
    final images = [
      'assets/images/Spectre.png',
      'assets/images/carousel2.png',
      'assets/images/Carousel 3.png',
    ];
    return CarouselSlider(
      options: CarouselOptions(
        height: 112,
        autoPlay: true,
        viewportFraction: 1,
        autoPlayInterval: const Duration(seconds: 5),
        autoPlayAnimationDuration:
        const Duration(milliseconds: 800),
      ),
      items: images.map((image) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Image.asset(
            image,
            fit: BoxFit.contain,
          ),
        );
      }).toList(),
    );
  }
}
