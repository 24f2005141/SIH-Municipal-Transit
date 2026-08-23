import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:async';
import 'BusTrackingHomeScreen.dart';
import 'BusTrackingMapView.dart';

void main() {
  runApp(MunicipalTransitApp());
}

class MunicipalTransitApp extends StatelessWidget {
  const MunicipalTransitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Municipal Transit',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        scaffoldBackgroundColor: Color(0xFFF5D5D0),
      ),
      home: BusTrackingHomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
