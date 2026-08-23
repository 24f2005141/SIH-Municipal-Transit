import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'dart:async';
import 'models/data_model.dart';

class BusTrackingMapScreen extends StatefulWidget {
  final String destination;

  const BusTrackingMapScreen({super.key, required this.destination});

  @override
  _BusTrackingMapScreenState createState() => _BusTrackingMapScreenState();
}

class _BusTrackingMapScreenState extends State<BusTrackingMapScreen> {
  GoogleMapController? mapController;
  Location location = Location();
  Set<Marker> markers = {};
  Set<Polyline> polylines = {};
  StreamSubscription<LocationData>? locationSubscription;
  LatLng? userLocation;
  List<Bus> nearbyBuses = [];

  @override
  void initState() {
    super.initState();
    _initializeLocation();
    _simulateNearbyBuses();
  }

  Future<void> _initializeLocation() async {
    bool serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) return;
    }

    PermissionStatus permissionGranted = await location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await location.requestPermission();
      if (permissionGranted != PermissionStatus.granted) return;
    }

    LocationData locationData = await location.getLocation();
    setState(() {
      userLocation = LatLng(locationData.latitude!, locationData.longitude!);
      _addUserMarker();
    });

    _startLocationTracking();
  }

  void _startLocationTracking() {
    locationSubscription = location.onLocationChanged.listen((
      LocationData locationData,
    ) {
      setState(() {
        userLocation = LatLng(locationData.latitude!, locationData.longitude!);
        _updateUserMarker();
      });
    });
  }

  void _addUserMarker() {
    if (userLocation != null) {
      markers.add(
        Marker(
          markerId: MarkerId('user_location'),
          position: userLocation!,
          infoWindow: InfoWindow(title: 'Your Location'),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
        ),
      );
    }
  }

  void _updateUserMarker() {
    markers.removeWhere((marker) => marker.markerId.value == 'user_location');
    _addUserMarker();
  }

  void _simulateNearbyBuses() {
    // Simulate bus data - replace with real API calls
    nearbyBuses = [
      Bus(
        id: 'bus1',
        route: 'Route 1',
        location: LatLng(13.0827, 80.2707), // Chennai coordinates
        eta: '5 mins',
        capacity: '15/40 passengers',
        latitude: 13.0827,
        longitude: 80.2707,
      ),
      Bus(
        id: 'bus2',
        route: 'Route 2',
        location: LatLng(13.1186, 80.1558),
        eta: '12 mins',
        capacity: '28/45 passengers',
        latitude: 13.1186,
        longitude: 80.1558,
      ),
    ];

    _addBusMarkers();
    _simulateBusMovement();
  }

  void _addBusMarkers() {
    for (Bus bus in nearbyBuses) {
      markers.add(
        Marker(
          markerId: MarkerId(bus.id),
          position: bus.location,
          infoWindow: InfoWindow(
            title: bus.route,
            snippet: 'ETA: ${bus.eta} | ${bus.capacity}',
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueGreen,
          ),
          onTap: () => _showBusDetails(bus),
        ),
      );
    }
  }

  void _simulateBusMovement() {
    Timer.periodic(Duration(seconds: 3), (timer) {
      setState(() {
        for (int i = 0; i < nearbyBuses.length; i++) {
          // Simulate small movements
          double newLat = nearbyBuses[i].location.latitude + (0.001 * (i + 1));
          double newLng =
              nearbyBuses[i].location.longitude + (0.0005 * (i + 1));
          nearbyBuses[i].location = LatLng(newLat, newLng);
        }

        markers.removeWhere(
          (marker) => marker.markerId.value.startsWith('bus_'),
        );
        _addBusMarkers();
      });
    });
  }

  void _showBusDetails(Bus bus) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Icon(Icons.directions_bus, color: Colors.green, size: 30),
                SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        bus.route,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Arriving in ${bus.eta}',
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildInfoItem('Capacity', bus.capacity),
                _buildInfoItem('Next Stop', 'Central Station'),
                _buildInfoItem('Fare', '₹15'),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _trackBus(bus);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: Text('Track This Bus'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 5),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
      ],
    );
  }

  void _trackBus(Bus bus) {
    // Implement bus tracking logic here
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Now tracking ${bus.route}'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            mapType: MapType.normal,
            initialCameraPosition: CameraPosition(
              target: userLocation ?? LatLng(13.0827, 80.2707),
              zoom: 14.0,
            ),
            markers: markers,
            polylines: polylines,
            onMapCreated: (GoogleMapController controller) {
              mapController = controller;
            },
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
          ),

          // Top Header
          SafeArea(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 5,
                          ),
                        ],
                      ),
                      child: Icon(Icons.arrow_back),
                    ),
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 5,
                          ),
                        ],
                      ),
                      child: Text(
                        'To: ${widget.destination}',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    locationSubscription?.cancel();
    super.dispose();
  }
}

class BusTrackingMapView extends StatelessWidget {
  final String destination;
  const BusTrackingMapView({super.key, required this.destination});

  @override
  Widget build(BuildContext context) {
    // Placeholder UI for map view
    return Scaffold(
      appBar: AppBar(title: Text('Bus Tracking Map')),
      body: Center(child: Text('Tracking buses to: $destination')),
    );
  }
}
