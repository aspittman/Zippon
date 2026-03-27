import 'package:flutter/material.dart';

class ZipponAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String userName;
  final VoidCallback onUserTap;

  const ZipponAppBar({
    super.key,
    required this.userName,
    required this.onUserTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        'Welcome, $userName',
        style: const TextStyle(
          fontFamily: 'Roboto',
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
      centerTitle: false,
      leading: IconButton(
        icon: const Icon(Icons.person, color: Colors.black),
        onPressed: onUserTap,
      ),
      actions: [
        PopupMenuButton<String>(
          onSelected: (value) {
            // Handle menu item selection
            switch (value) {
              case 'restaurants':
                // TODO: Navigate to restaurants section
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Restaurants selected')),
                );
                break;
              case 'home_services':
                // TODO: Navigate to home services section
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Home Services selected')),
                );
                break;
              case 'automotive':
                // TODO: Navigate to automotive section
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Automotive selected')),
                );
                break;
            }
          },
          itemBuilder: (BuildContext context) => [
            const PopupMenuItem<String>(
              value: 'restaurants',
              child: Text('Restaurants'),
            ),
            const PopupMenuItem<String>(
              value: 'home_services',
              child: Text('Home Services'),
            ),
            const PopupMenuItem<String>(
              value: 'automotive',
              child: Text('Automotive'),
            ),
          ],
        ),
      ],
      backgroundColor: Colors.blue,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
