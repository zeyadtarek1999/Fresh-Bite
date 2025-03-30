// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:geolocator/geolocator.dart';
//
// class MapScreen extends StatefulWidget {
//   @override
//   _MapScreenState createState() => _MapScreenState();
// }
//
// class _MapScreenState extends State<MapScreen> {
//   late GoogleMapController mapController;
//   late Position _currentPosition;
//
//   // Set initial location
//   static const LatLng _initialPosition = LatLng(30.0444, 31.2357); // Cairo's coordinates
//
//   // Fetch current location
//   Future<void> _fetchLocation() async {
//     try {
//       Position position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high,
//       );
//       setState(() {
//         _currentPosition = position;
//       });
//       mapController.animateCamera(
//         CameraUpdate.newCameraPosition(
//           CameraPosition(
//             target: LatLng(position.latitude, position.longitude),
//             zoom: 14.0,
//           ),
//         ),
//       );
//     } catch (e) {
//       print('Error fetching location: $e');
//     }
//   }
//
//   // Map created callback
//   void _onMapCreated(GoogleMapController controller) {
//     mapController = controller;
//     _fetchLocation(); // Fetch location when map is created
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("خريطة التوصيل"),
//         centerTitle: true,
//       ),
//       body: GoogleMap(
//         onMapCreated: _onMapCreated,
//         initialCameraPosition: CameraPosition(
//           target: _initialPosition,
//           zoom: 14.0,
//         ),
//         markers: {
//           if (_currentPosition != null)
//             Marker(
//               markerId: MarkerId("1"),
//               position: LatLng(_currentPosition.latitude, _currentPosition.longitude),
//               infoWindow: InfoWindow(
//                 title: 'موقعك الحالي',
//                 snippet: 'تفاصيل الموقع',
//               ),
//             ),
//         },
//       ),
//     );
//   }
// }
