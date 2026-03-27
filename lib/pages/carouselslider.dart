import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class CouponSlide {
  final String imageUrl;
  final String title;
  final String subtitle;
  final String actionLabel;
  final VoidCallback onAction;

  CouponSlide({
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.onAction,
  });
}

class ZipponCarouselSlider extends StatefulWidget {
  final List<CouponSlide> slides;
  final double height;

  const ZipponCarouselSlider({
    super.key,
    required this.slides,
    this.height = 180.0,
  });

  @override
  State<ZipponCarouselSlider> createState() => _ZipponCarouselSliderState();
}

class _ZipponCarouselSliderState extends State<ZipponCarouselSlider> {
  int currentIndex = 0;
  final CarouselSliderController _controller = CarouselSliderController();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CarouselSlider(
          carouselController: _controller,
          items: widget.slides.map((slide) {
            return Builder(
              builder: (BuildContext context) {
                return Stack(
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.width,
                      margin: const EdgeInsets.symmetric(horizontal: 5.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.grey.shade200,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(slide.imageUrl, fit: BoxFit.cover),
                      ),
                    ),
                    Positioned(
                      left: 16,
                      right: 16,
                      bottom: 16,
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.black45,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              slide.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              slide.subtitle,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 8),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orangeAccent,
                                minimumSize: const Size(120, 36),
                              ),
                              onPressed: slide.onAction,
                              child: Text(slide.actionLabel),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          }).toList(),
          options: CarouselOptions(
            height: widget.height,
            autoPlay: true,
            enlargeCenterPage: true,
            viewportFraction: 0.9,
            onPageChanged: (index, reason) {
              setState(() {
                currentIndex = index;
              });
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: widget.slides.asMap().entries.map((entry) {
            return GestureDetector(
              onTap: () {
                _controller.animateToPage(entry.key);
              },
              child: Container(
                width: 10.0,
                height: 10.0,
                margin: const EdgeInsets.symmetric(horizontal: 3.0),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: currentIndex == entry.key
                      ? Colors.blueAccent
                      : Colors.grey.withAlpha((0.4 * 255).toInt()),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
