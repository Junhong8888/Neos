// home_screen.dart (Full updated code)
import 'package:flutter/material.dart';

// 1. Define the typedef for clarity
typedef VoidCallback = void Function();

class HomeScreen extends StatelessWidget {
 // 2. Define the new required callback in the constructor
 final VoidCallback onViewAllPressed;
 
 const HomeScreen({super.key, required this.onViewAllPressed}); 

 @override
 Widget build(BuildContext context) {
  // Scaffold is removed as the parent (NationalIDApp) provides it.
  return SafeArea(
   child: SingleChildScrollView(
    child: Padding(
     padding: const EdgeInsets.symmetric(horizontal: 24.0),
     child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
       const SizedBox(height: 20.0),
       
       // Header/Title
       _buildHeader(),
       const SizedBox(height: 30.0),

       // ... other home screen widgets (e.g., ID card preview, quick access buttons) ...
       
       // Recent Activity Preview Section
       _buildRecentActivityPreview(),
       const SizedBox(height: 40.0),
       
       // Dummy content to make the screen scrollable
       _buildPlaceholderCard('Card 1'),
       _buildPlaceholderCard('Card 2'),
       const SizedBox(height: 100),
      ],
     ),
    ),
   ),
  );
 }

 Widget _buildHeader() {
  return const Row(
   mainAxisAlignment: MainAxisAlignment.start,
   children: <Widget>[
    Text('🇲🇾', style: TextStyle(fontSize: 32.0)),
    SizedBox(width: 8.0),
    Text(
     'Neos ID',
     style: TextStyle(
      fontSize: 24.0,
      fontWeight: FontWeight.bold,
     ),
    ),
   ],
  );
 }

 Widget _buildRecentActivityPreview() {
  return Column(
   children: [
    Row(
     mainAxisAlignment: MainAxisAlignment.spaceBetween,
     children: [
      const Text(
       'Recent Activity Preview',
       style: TextStyle(fontSize: 22.0, fontWeight: FontWeight.bold),
      ),
      // 3. ATTACH THE CALLBACK TO THE BUTTON
      TextButton(
       onPressed: onViewAllPressed, // Calls the function to switch the tab
       child: const Text(
        'View All',
        style: TextStyle(
         color: Colors.black, 
         fontWeight: FontWeight.bold,
        ),
       ),
      ),
     ],
    ),
    const SizedBox(height: 16.0),
    // Placeholder activity list items (from screenshot 2025-12-10 104258.png)
    _buildActivityItem('JPJ accessed “Name + Address”', '2h ago'),
    _buildActivityItem('OCBC Bank accessed “Name + Address”', '3days ago'),
    // You can add more placeholder items here
   ],
  );
 }

 Widget _buildActivityItem(String text, String time) {
  return Container(
   margin: const EdgeInsets.only(bottom: 8.0),
   padding: const EdgeInsets.all(12.0),
   decoration: BoxDecoration(
    color: Colors.grey.shade100,
    borderRadius: BorderRadius.circular(8.0),
   ),
   child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
     Expanded(
      child: Text(
       '$text --------', 
       style: const TextStyle(fontSize: 16.0, height: 1.4),
      ),
     ),
     Text(
      time,
      style: TextStyle(fontSize: 14.0, color: Colors.grey.shade600),
     ),
    ],
   ),
  );
 }
 
 Widget _buildPlaceholderCard(String title) {
  return Container(
   margin: const EdgeInsets.only(bottom: 16.0),
   height: 150,
   decoration: BoxDecoration(
    color: Colors.grey.shade200,
    borderRadius: BorderRadius.circular(12.0),
   ),
   child: Center(child: Text(title)),
  );
 }
}
