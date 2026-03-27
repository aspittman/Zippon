import 'package:flutter/material.dart';
import 'package:zippon/pages/coupon_search_delegate.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Coupons'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: 'Search for coupons...',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (value) {
                showSearch(
                  context: context,
                  delegate: CouponSearchDelegate(),
                  query: value,
                );
              },
            ),
            const SizedBox(height: 20),
            const Text('Enter a search term and press enter to search.'),
          ],
        ),
      ),
    );
  }
}