import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart'; 
import 'report_missing_form.dart'; // Assuming your new form is named 'report_missing_form.dart'

class ReportMissingScreen extends StatefulWidget {
const ReportMissingScreen({super.key});

@override
State<ReportMissingScreen> createState() => _ReportMissingScreenState();
}

class _ReportMissingScreenState extends State<ReportMissingScreen> {
// Define a controller for the map
late GoogleMapController mapController;

// Coordinates for Kuala Lumpur (Example: Petronas Twin Towers)
static const LatLng _center = LatLng(3.1578, 101.7118);

void _onMapCreated(GoogleMapController controller) {
mapController = controller;
}

// --- Helper Widgets ---

Widget _buildMapPlaceholder() {
// Use the same container structure as the placeholder, but embed the GoogleMap
return Column(
 children: [
 // Real Map Widget
 Container(
  height: 180,
  decoration: BoxDecoration(
  borderRadius: BorderRadius.circular(8.0),
  border: Border.all(color: Colors.grey.shade400, width: 1),
  ),
  child: ClipRRect(
  borderRadius: BorderRadius.circular(8.0),
  child: GoogleMap(
   onMapCreated: _onMapCreated,
   initialCameraPosition: const CameraPosition(
   target: _center,
   zoom: 14.0, // Zoom level
   ),
   // Add a marker to show the last detected location
   markers: {
   Marker(
    markerId: const MarkerId('last_used_location'),
    position: _center,
    infoWindow: const InfoWindow(title: 'Last Used Location'),
   ),
   },
   mapType: MapType.normal,
   myLocationButtonEnabled: false,
   zoomControlsEnabled: false,
  ),
  ),
 ),
 const SizedBox(height: 8.0),
 
 // Location Tag (Unchanged)
 _buildLocationTag(),
 ],
);
}


@override
Widget build(BuildContext context) {
// Get the status bar height
final double statusBarHeight = MediaQuery.of(context).padding.top;
 
return Scaffold(
 extendBody: true,
 extendBodyBehindAppBar: true, 
 
 appBar: AppBar(
 backgroundColor: Colors.transparent,
 elevation: 0,
 leading: IconButton(
  onPressed: () => Navigator.of(context).pop(), 
  icon: const Icon(Icons.arrow_back, color: Colors.black),
 ),
 ),
 
 body: SingleChildScrollView(
 child: Padding(
  padding: const EdgeInsets.symmetric(horizontal: 24.0),
  child: Column(
  crossAxisAlignment: CrossAxisAlignment.stretch,
  children: <Widget>[
   
   SizedBox(height: statusBarHeight + kToolbarHeight),

   // 1. Header 
   _buildHeader(),
   const SizedBox(height: 30.0),

   // 2. Alert Box
   _buildAlertBox(),
   const SizedBox(height: 20.0),

   // 3. Map Section Title
   const Text(
   'IC last used in...',
   style: TextStyle(
    fontSize: 20.0,
    fontWeight: FontWeight.bold,
   ),
   ),
   const SizedBox(height: 16.0),

   // 4. Map Placeholder -> Now Real Map
   _buildMapPlaceholder(),
   const SizedBox(height: 20.0),

   // 5. Usage History Header
   const Text(
   'Usage History (Last 24 Hours)',
   style: TextStyle(
    fontSize: 20.0,
    fontWeight: FontWeight.bold,
   ),
   ),
   const SizedBox(height: 16.0),

   // 6. Usage History Item
   _buildUsageHistoryItem(),
   const SizedBox(height: 40.0),

   // 7. Action Buttons (FIXED: Moved into the Column)
   _buildActionButton(context, 'Report as Lost/Stolen', isRed: true), // Corrected call
   const SizedBox(height: 16.0),
   _buildActionButton(context, 'All Activity is Mine', isRed: false), // Corrected call
   const SizedBox(height: 40.0),
  ],
  ),
 ),
 ),
);
}

// --- Helper Widgets (Rest of the class methods unchanged) ---

Widget _buildHeader() {
return Row(
 mainAxisAlignment: MainAxisAlignment.start,
 children: const <Widget>[
 Text('🇲🇾', style: TextStyle(fontSize: 32.0)),
 SizedBox(width: 8.0),
 Expanded(
  child: Text(
  'Neos ID\nReport Missing',
  style: TextStyle(
   fontSize: 24.0,
   fontWeight: FontWeight.bold,
   height: 1.2,
  ),
  ),
 ),
 ],
);
}

Widget _buildAlertBox() {
return Container(
 padding: const EdgeInsets.all(16.0),
 decoration: BoxDecoration(
 color: Colors.red.shade100,
 borderRadius: BorderRadius.circular(8.0),
 border: Border.all(color: Colors.red.shade400, width: 1),
 ),
 child: Row(
 crossAxisAlignment: CrossAxisAlignment.start,
 children: [
  const Icon(Icons.warning, color: Colors.red, size: 28.0),
  const SizedBox(width: 12.0),
  Expanded(
  child: Column(
   crossAxisAlignment: CrossAxisAlignment.start,
   children: [
   const Text(
    'IC Usage Detected',
    style: TextStyle(
    color: Colors.red,
    fontWeight: FontWeight.bold,
    fontSize: 18.0,
    ),
   ),
   const SizedBox(height: 4.0),
   Text(
    'Your IC has been used 1 times in the last 24 hours.\nIf this wasn\'t you, please report it immediately.',
    style: TextStyle(
    color: Colors.grey.shade800,
    fontSize: 14.0,
    ),
   ),
   ],
  ),
  ),
 ],
 ),
);
}

Widget _buildLocationTag() {
// Extracted Location Tag logic from _buildMapPlaceholder
return Container(
 padding: const EdgeInsets.all(8.0),
 decoration: BoxDecoration(
 color: Colors.grey.shade100,
 borderRadius: BorderRadius.circular(8.0),
 border: Border.all(color: Colors.grey.shade300),
 ),
 child: Row(
 children: [
  const Icon(Icons.info_outline, size: 18, color: Colors.blue),
  const SizedBox(width: 8.0),
  const Text(
  'Location Detected',
  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
  ),
  const SizedBox(width: 16.0),
  Text(
  'Last usage: 2 hours ago in Kuala Lumpur',
  style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
  ),
  const Spacer(),
  const Icon(Icons.close, size: 18, color: Colors.grey),
 ],
 ),
);
}

Widget _buildUsageHistoryItem() {
return Container(
 padding: const EdgeInsets.all(16.0),
 decoration: BoxDecoration(
 color: Colors.green.shade100,
 borderRadius: BorderRadius.circular(8.0),
 border: Border.all(color: Colors.green.shade400, width: 1),
 ),
 child: Row(
 children: [
  const Icon(Icons.account_balance, color: Colors.green, size: 30.0),
  const SizedBox(width: 12.0),
  Expanded(
  child: Column(
   crossAxisAlignment: CrossAxisAlignment.start,
   children: [
   Text(
    'National Bank',
    style: TextStyle(
    color: Colors.grey.shade900,
    fontWeight: FontWeight.bold,
    fontSize: 16.0,
    ),
   ),
   Text(
    'Account opening verification',
    style: TextStyle(
    color: Colors.grey.shade700,
    fontSize: 14.0,
    ),
   ),
   const SizedBox(height: 4.0),
   Row(
    children: [
    Icon(Icons.location_on, size: 14, color: Colors.grey.shade600),
    const SizedBox(width: 4.0),
    Text(
     'Jalan Sultan Ismail, Kuala Lumpur',
     style: TextStyle(
     fontSize: 13.0,
     color: Colors.grey.shade600,
     ),
    ),
    ],
   ),
   ],
  ),
  ),
  Text(
  '2:45 PM',
  style: TextStyle(
   color: Colors.grey.shade900,
   fontWeight: FontWeight.bold,
   fontSize: 16.0,
  ),
  ),
 ],
 ),
);
}

Widget _buildActionButton(BuildContext context, String text, {required bool isRed}) {
 return ElevatedButton(
  onPressed: () {
   print('$text button pressed!');
   
   if (isRed) {
    // Navigate to the new form screen when 'Report as Lost/Stolen' is pressed
    Navigator.of(context).push(
     MaterialPageRoute(
      // Ensure this matches the class name in report_missing_form.dart
      builder: (context) => const ReportMissingFormScreen(), 
     ),
    );
   }
  },
  style: ElevatedButton.styleFrom(
   backgroundColor: isRed ? Colors.red.shade700 : Colors.green.shade700,
   foregroundColor: Colors.white,
   minimumSize: const Size(double.infinity, 50),
   shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(8.0),
   ),
   padding: const EdgeInsets.symmetric(vertical: 14.0),
  ),
  child: Text(
   text,
   style: const TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
  ),
 );
}
}

// NOTE: You must have a separate file named 'report_missing_form.dart' 
// that contains the ReportMissingFormScreen widget implementation.