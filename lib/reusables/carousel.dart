import 'package:flutter/material.dart';

class Carousel extends StatefulWidget {
  const Carousel({super.key});

  @override
  State<Carousel> createState() => _CarouselState();
}

class _CarouselState extends State<Carousel> {
  final ScrollController _controller = ScrollController();

  final images = [
    'assets/images/hp.png',
    'assets/images/toshiba.png',
    'assets/images/lenovo.png',
    'assets/images/asus.png',
    'assets/images/acer.png',
    'assets/images/hp.png',
    'assets/images/toshiba.png',
    'assets/images/lenovo.png',
    'assets/images/asus.png',
    'assets/images/acer.png',
    'assets/images/hp.png',
    'assets/images/toshiba.png',
    'assets/images/lenovo.png',
    'assets/images/asus.png',
    'assets/images/acer.png',
    'assets/images/hp.png',
    'assets/images/toshiba.png',
    'assets/images/lenovo.png',
    'assets/images/asus.png',
    'assets/images/acer.png',
    'assets/images/hp.png',
    'assets/images/toshiba.png',
    'assets/images/lenovo.png',
    'assets/images/asus.png',
    'assets/images/acer.png',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _startScroll());
  }

  Future<void> _startScroll() async {
    while (mounted) {
      await Future.delayed(const Duration(milliseconds: 30));
      if (!mounted) return;

      if (_controller.hasClients) {
        final max = _controller.position.maxScrollExtent;
        final current = _controller.offset;

        if (current >= max) {
          _controller.jumpTo(0);
        } else {
          _controller.jumpTo(current + 1);
        }
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final looped = [...images, ...images, ...images];

    return SizedBox(
      height: 80,
      child: SingleChildScrollView(
        controller: _controller,
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        child: Row(
          children: looped.map((image) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Image.asset(image, height: 60, fit: BoxFit.contain),
            );
          }).toList(),
        ),
      ),
    );
  }
}