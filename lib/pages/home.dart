import 'package:flutter/material.dart';
import 'package:zippon/pages/appbar.dart';
import 'package:zippon/pages/userinfo.dart';
import 'package:zippon/pages/carouselslider.dart';

class ZipponHomePage extends StatefulWidget {
  const ZipponHomePage({super.key});

  @override
  State<ZipponHomePage> createState() => _SearchBarAppState();
}

class _SearchBarAppState extends State<ZipponHomePage> {
  bool isDark = false;
  bool isLoading = true;
  List<CouponSlide> latestCouponSlides = [];
  List<CouponSlide> popularCouponSlides = [];

  @override
  void initState() {
    super.initState();
    _loadCoupons();
  }

  Future<void> _loadCoupons() async {
    await Future.delayed(const Duration(milliseconds: 500));
    setState(() {
      latestCouponSlides = [
        CouponSlide(
          imageUrl: 'assets/sample1.jpg',
          title: '20% off Coffee',
          subtitle: 'Valid at all participating cafes this week.',
          actionLabel: 'Use now',
          onAction: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Applied 20% off Coffee')),
            );
          },
        ),
        CouponSlide(
          imageUrl: 'assets/sample2.jpg',
          title: 'Free Dessert',
          subtitle: 'Get a free dessert with any main course.',
          actionLabel: 'Claim',
          onAction: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Free Dessert claimed')),
            );
          },
        ),
        CouponSlide(
          imageUrl: 'assets/sample3.jpg',
          title: '30% off Shoes',
          subtitle: 'Limited time offer on top brands.',
          actionLabel: 'Shop',
          onAction: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Shopping coupon selected')),
            );
          },
        ),
      ];
      popularCouponSlides = [
        CouponSlide(
          imageUrl: 'assets/sample4.jpg',
          title: 'Buy 1 Get 1',
          subtitle: 'Works on selected items in-store.',
          actionLabel: 'Redeem',
          onAction: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Buy 1 Get 1 active')),
            );
          },
        ),
        CouponSlide(
          imageUrl: 'assets/sample5.jpg',
          title: 'Free Delivery',
          subtitle: 'Applicable for orders over 20 dollars.',
          actionLabel: 'Order now',
          onAction: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Free delivery unlocked')),
            );
          },
        ),
        CouponSlide(
          imageUrl: 'assets/sample6.jpg',
          title: '25% Off Electronics',
          subtitle: 'This weekend only!',
          actionLabel: 'Save',
          onAction: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Electronics discount applied')),
            );
          },
        ),
      ];
      isLoading = false;
    });
  }

  void toggleTheme() {
    setState(() {
      isDark = !isDark;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        appBar: ZipponAppBar(
          userName: 'Person',
          onUserTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => UserInfoPage(userName: 'Person')),
            );
          },
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: ZipponAppBar(
        userName: 'Person',
        onUserTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => UserInfoPage(userName: 'Person')),
          );
        },
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Deals near me',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ZipponCarouselSlider(slides: latestCouponSlides, height: 220),
            const SizedBox(height: 24),
            const Text(
              'Most Popular',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ZipponCarouselSlider(slides: popularCouponSlides, height: 220),
          ],
        ),
      ),
    );
  }
}
