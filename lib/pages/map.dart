import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  Position? _currentPosition;
  final Set<Marker> _markers = {};

  // Sample coupon locations
  final List<Map<String, dynamic>> _coupons = [
    {
      'title': '20% off Coffee',
      'subtitle': 'Valid at all participating cafes',
      'position': const LatLng(37.7749, -122.4194), // San Francisco
    },
    {
      'title': 'Free Dessert',
      'subtitle': 'With any main course',
      'position': const LatLng(37.7849, -122.4094), // Near SF
    },
    {
      'title': '30% off Shoes',
      'subtitle': 'Limited time offer',
      'position': const LatLng(37.7649, -122.4294), // Another location
    },
  ];

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
    _addCouponMarkers();
  }

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return;
    }

    _currentPosition = await Geolocator.getCurrentPosition();
    setState(() {});
  }

  void _addCouponMarkers() {
    for (var coupon in _coupons) {
      _markers.add(
        Marker(
          markerId: MarkerId(coupon['title']),
          position: coupon['position'],
          infoWindow: InfoWindow(
            title: coupon['title'],
            snippet: coupon['subtitle'],
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nearby Coupons'),
        backgroundColor: Colors.blue,
      ),
      body: _currentPosition == null
          ? const Center(child: CircularProgressIndicator())
          : GoogleMap(
              initialCameraPosition: CameraPosition(
                target: LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
                zoom: 14.0,
              ),
              myLocationEnabled: true,
              myLocationButtonEnabled: true,
              markers: _markers,
            ),
    );
  }
}