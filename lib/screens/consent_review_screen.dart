// lib/screens/consent_review_screen.dart (MODIFIED to use a Dialog for Success)

import 'package:flutter/material.dart';

class ConsentReviewScreen extends StatelessWidget {
  final String serviceName;
  
  const ConsentReviewScreen({super.key, required this.serviceName});

  // --- NEW: Approved Dialog Widget ---
  void _showApprovedDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false, // User must press OK
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Icon and Title
                  Row(
                    children: [
                      const Icon(Icons.info_outline, color: Colors.black, size: 24.0),
                      const SizedBox(width: 8.0),
                      const Text(
                        'Approved',
                        style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  // Close Icon (optional, usually only OK is used)
                  GestureDetector(
                    onTap: () => Navigator.pop(dialogContext),
                    child: const Icon(Icons.close, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 15.0),
              const Text(
                'Your data has been sent.',
                style: TextStyle(fontSize: 16.0),
              ),
              const SizedBox(height: 20.0),
              ElevatedButton(
                onPressed: () {
                  // 1. Dismiss the dialog
                  Navigator.pop(dialogContext); 
                  
                  // 2. Navigate back to the Services screen (closing the ConsentReviewScreen)
                  //Navigator.pushReplacementNamed(context, '/passLog'); 
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14.0),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
                ),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      },
    );
  }
  // ------------------------------------


  @override
  Widget build(BuildContext context) {
    // Data fields to be displayed (unchanged)
    final List<Map<String, String>> dataFields = [
      {'title': 'Name', 'subtitle': 'Jane Lee Xiao Wen'},
      {'title': 'Address', 'subtitle': '123 Jalan ABC, Taman DEF\n56000 Cheras, Kuala Lumpur'},
      {'title': 'Photo', 'subtitle': 'ID Photo'},
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        elevation: 0,
        toolbarHeight: 0, 
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeader(),
                const SizedBox(height: 20.0),
                
                // Content Card/Container (unchanged)
                Container(
                  padding: const EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.0),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: const Offset(0, 3), 
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        '$serviceName requests access ....',
                        style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
                      ),
                      const Divider(height: 30, thickness: 1),
                      
                      ...dataFields.map((data) => 
                        _buildDataFieldRow(data['title']!, data['subtitle']!)
                      ),
                      
                      const SizedBox(height: 15.0),
                      
                      const Text(
                        'Access Days',
                        style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8.0),
                      _buildAccessDaysInput(),
                    ],
                  ),
                ),
                
                const SizedBox(height: 40.0),
                
                // Action Buttons (Allow/Deny)
                Row(
                  children: [
                    _buildActionButton(context, 'Allow', Colors.grey.shade300, Colors.black, true),
                    const SizedBox(width: 16.0),
                    _buildActionButton(context, 'Deny', Colors.black, Colors.white, false),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- Helper Methods ---

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Text('🇲🇾', style: TextStyle(fontSize: 32.0)),
            SizedBox(width: 8.0),
            Text(
              'Neos ID',
              style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 10.0),
        const Text(
          'Consent Review Screen',
          style: TextStyle(fontSize: 28.0, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildDataFieldRow(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Transform.scale(
            scale: 1.2,
            child: Checkbox(
              value: true, 
              onChanged: (bool? value) {}, 
              activeColor: Colors.black,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.0)),
            ),
          ),
          const SizedBox(width: 8.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
                ),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 14.0, color: Colors.grey.shade600, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccessDaysInput() {
    return Container(
      height: 100, 
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400, width: 1.0),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: const TextField(
        maxLines: null,
        expands: true,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          hintText: 'Value',
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),
      ),
    );
  }

  // MODIFIED NAVIGATION LOGIC
  Widget _buildActionButton(BuildContext context, String text, Color background, Color foreground, bool isAllow) {
    // Note: The screenshot shows 'Allow' as gray (background) and 'Deny' as black (background). 
    // The previous code had the colors swapped for 'Allow' (black) and 'Deny' (grey). 
    // I will stick to the latest screenshot's color scheme: Allow=Grey/Black, Deny=Black/White.
    final btnBackground = isAllow ? Colors.grey.shade300 : Colors.black;
    final btnForeground = isAllow ? Colors.black : Colors.white;

    return Expanded(
      child: ElevatedButton(
        onPressed: () {
          if (isAllow) {
            // 1. Show the success dialog
            _showApprovedDialog(context); 
            // The actual screen dismissal (Navigator.pop(context)) happens inside the dialog's 'OK' button handler.
          } else {
            // Deny action: Just pops back to ServicesScreen
            Navigator.pop(context); 
            print('Consent denied for $serviceName!');
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: btnBackground,
          foregroundColor: btnForeground,
          padding: const EdgeInsets.symmetric(vertical: 14.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}