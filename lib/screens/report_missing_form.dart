import 'package:flutter/material.dart';
// Assuming ReportConfirmationScreen is no longer used, but keeping the import
// Assuming this refers to the screen that contains the pop-up logic
import 'report_status.dart'; 

class ReportMissingFormScreen extends StatelessWidget {
 const ReportMissingFormScreen({super.key});

 @override
 Widget build(BuildContext context) {
  // Get the status bar height for app bar padding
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
       // Push content down below the transparent AppBar
       SizedBox(height: statusBarHeight + kToolbarHeight),

       // Header: Neos ID Report Missing Form
       _buildHeader(),
       const SizedBox(height: 30.0),

       // Alert Box: Report Lost or Stolen IC
       _buildAlertBox(),
       const SizedBox(height: 20.0),
       
       // Report Details Form
       _buildReportDetailsForm(),
       const SizedBox(height: 20.0),
       
       // What happens next information box
       _buildInfoBox(),
       const SizedBox(height: 30.0),

       // Action Buttons
       _buildConfirmButton(context),
       const SizedBox(height: 16.0),
       _buildCancelButton(context),
       const SizedBox(height: 40.0),
      ],
     ),
    ),
   ),
  );
 }

 // --- Helper Widgets for the Form Screen ---

 Widget _buildHeader() {
  return Column(
   crossAxisAlignment: CrossAxisAlignment.start,
   children: const <Widget>[
    // Flag and Title
    Row(
     mainAxisAlignment: MainAxisAlignment.start,
     children: [
      Text('🇲🇾', style: TextStyle(fontSize: 32.0)),
      SizedBox(width: 8.0),
      Text('Neos ID', style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold)),
     ],
    ),
    SizedBox(height: 4.0),
    // Subtitle
    Text(
     'Report Missing Form',
     style: TextStyle(
      fontSize: 24.0,
      fontWeight: FontWeight.bold,
     ),
    ),
   ],
  );
 }

 Widget _buildAlertBox() {
  return Container(
   padding: const EdgeInsets.all(16.0),
   decoration: BoxDecoration(
    color: Colors.red.shade100, // Light red background
    borderRadius: BorderRadius.circular(8.0),
    border: Border.all(color: Colors.red.shade400, width: 1),
   ),
   child: Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
     const Icon(Icons.warning, color: Colors.red, size: 28.0),
     const SizedBox(width: 12.0),
     Expanded(
      child: Text(
       'Report Lost or Stolen IC\nThis will immediately freeze all access to your digital identity and notify relevant authorities.',
       style: TextStyle(
        color: Colors.grey.shade800,
        fontSize: 14.0,
        height: 1.4
       ),
      ),
     ),
    ],
   ),
  );
 }

 Widget _buildReportDetailsForm() {
  return Column(
   crossAxisAlignment: CrossAxisAlignment.start,
   children: [
    const Text(
     'Report Details',
     style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
    ),
    const SizedBox(height: 10.0),

    // When did you lose your IC?
    _buildFormField(
     label: 'When did you lose your IC? *',
     hint: 'Value',
     suffixIcon: Icons.calendar_today,
     readOnly: true, // Typically read-only for date picker
     onTap: () => print('Date Picker opened'), 
    ),
    const SizedBox(height: 16.0),

    // Where did you lose it?
    _buildFormField(
     label: 'Where did you lose it? *',
     hint: 'Location or area (e.g KLCC)',
     maxLines: 1,
    ),
    const SizedBox(height: 16.0),

    // Additional Details (Optional)
    const Text(
     'Additional Details (Optional)',
     style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w600, color: Colors.black87),
    ),
    const SizedBox(height: 8.0),
    TextFormField(
     decoration: InputDecoration(
      hintText: 'Provide any additional info that might help to locate your IC or prevent fraud',
      contentPadding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
     ),
     maxLines: 4,
     minLines: 3,
    ),
   ],
  );
 }

 Widget _buildFormField({
  required String label,
  required String hint,
  IconData? suffixIcon,
  int maxLines = 1,
  bool readOnly = false,
  VoidCallback? onTap,
 }) {
  return Column(
   crossAxisAlignment: CrossAxisAlignment.start,
   children: [
    Text(
     label,
     style: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.w600, color: Colors.black87),
    ),
    const SizedBox(height: 8.0),
    TextFormField(
     readOnly: readOnly,
     onTap: onTap,
     decoration: InputDecoration(
      hintText: hint,
      suffixIcon: suffixIcon != null ? Icon(suffixIcon, color: Colors.grey.shade600) : null,
      contentPadding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 12.0),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
     ),
     maxLines: maxLines,
    ),
   ],
  );
 }

 Widget _buildInfoBox() {
  return Container(
   padding: const EdgeInsets.all(16.0),
   decoration: BoxDecoration(
    color: Colors.grey.shade100, // Light background
    borderRadius: BorderRadius.circular(8.0),
    border: Border.all(color: Colors.grey.shade300),
   ),
   child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
     Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       const Icon(Icons.info_outline, color: Colors.blue, size: 24.0),
       const SizedBox(width: 10.0),
       const Expanded(
        child: Text(
         'What happens next:',
         style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.0),
        ),
       ),
       GestureDetector(
        onTap: () => print('Close info box'), // Add logic to hide if needed
        child: const Icon(Icons.close, color: Colors.grey, size: 20.0),
       ),
      ],
     ),
     const SizedBox(height: 8.0),
     Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       _buildInfoListItem('Your digital ID will be immediately suspended'),
       _buildInfoListItem('All active tokens will be revoked (12 tokens)'),
       _buildInfoListItem('Police report will be filed automatically'),
       _buildInfoListItem('National Registration Department will be notified'),
       _buildInfoListItem('You\'ll receive a temporary digital ID within 24 hours'),
      ],
     ),
    ],
   ),
  );
 }
 
 static Widget _buildInfoListItem(String text) {
  return Padding(
   padding: const EdgeInsets.symmetric(vertical: 2.0),
   child: Text('• $text', style: TextStyle(fontSize: 14.0, color: Colors.grey.shade800)),
  );
 }


 Widget _buildConfirmButton(BuildContext context) {
 return ElevatedButton(
  onPressed: () {
   // Navigate to the Report Status Screen (which should trigger the pop-up)
   Navigator.of(context).pushReplacement( // Use pushReplacement to ensure the user can't go back to the form
    MaterialPageRoute(
     builder: (context) => const ReportStatusScreen(),
    ),
   );
  },
    // *** FIX: Re-adding the missing style and child definition ***
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.red.shade700,
      foregroundColor: Colors.white,
      minimumSize: const Size(double.infinity, 50),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
      padding: const EdgeInsets.symmetric(vertical: 14.0),
    ),
    child: const Text(
      'Confirm Report',
      style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
    ),
 ); // *** FIX: Closing the _buildConfirmButton method ***
 }

 Widget _buildCancelButton(BuildContext context) {
  return OutlinedButton(
   onPressed: () {
    Navigator.of(context).pop(); // Go back to the previous screen
   },
   style: OutlinedButton.styleFrom(
    foregroundColor: Colors.grey.shade700,
    side: BorderSide(color: Colors.grey.shade400, width: 1.0),
    minimumSize: const Size(double.infinity, 50),
    shape: RoundedRectangleBorder(
     borderRadius: BorderRadius.circular(8.0),
    ),
    padding: const EdgeInsets.symmetric(vertical: 14.0),
   ),
   child: const Text(
    'Cancel',
    style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
   ),
  );
 }
}