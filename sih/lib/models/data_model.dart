import 'package:google_maps_flutter/google_maps_flutter.dart';

class RecentRide {
  final String destination;
  final String busRoute;
  final String time;
  final bool isActive;
  final DateTime date;
  final double fare;
  RecentRide({
    required this.destination,
    required this.busRoute,
    required this.time,
    required this.isActive,
    required this.date,
    required this.fare,
  });
}

class Bus {
  final String id;
  final String route;
  LatLng location;
  final String eta;
  final String capacity;
  final double latitude;
  final double longitude;
  Bus({
    required this.id,
    required this.route,
    required this.location,
    required this.eta,
    required this.capacity,
    required this.latitude,
    required this.longitude,
  });
}
