// lib/screens/consent_review_screen.dart
import 'package:flutter/material.dart';

class ConsentReviewScreen extends StatelessWidget {
  final String serviceName;
  
  const ConsentReviewScreen({super.key, required this.serviceName});

  @override
  Widget build(BuildContext context) {
    // Determine which data fields to show based on the serviceName (simplified)
    final Map<String, bool> dataFields = {
      'Name': true,
      'Address': true,
      'Photo': true,
      'ID Number': serviceName.contains('Bank'), // Example logic
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text('Consent Review Screen', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeader(serviceName),
                const SizedBox(height: 20.0),
                
                // Data Access Checkboxes
                ...dataFields.entries.where((e) => e.value).map((entry) => 
                  _buildDataFieldRow(entry.key, entry.key == 'Name' ? 'Jane Lee Xiao Wen' : entry.key == 'Photo' ? 'ID Photo' : '123 Jalan ABC, Kuala Lumpur')
                ),
                
                const SizedBox(height: 30.0),
                
                // Access Days Input
                const Text(
                  'Access Days',
                  style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8.0),
                _buildAccessDaysInput(),
                
                const SizedBox(height: 40.0),
                
                // Action Buttons (Allow/Deny)
                Row(
                  children: [
                    _buildActionButton(context, 'Allow', Colors.black, Colors.white, true),
                    const SizedBox(width: 16.0),
                    _buildActionButton(context, 'Deny', Colors.grey.shade300, Colors.black, false),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(String serviceName) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '🇲🇾 Neos ID',
          style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8.0),
        Text(
          '$serviceName requests access ....',
          style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.w600),
        ),
        const Divider(height: 30, thickness: 1),
      ],
    );
  }

  Widget _buildDataFieldRow(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Checkbox(
            value: true, // Always checked for review purposes
            onChanged: (bool? value) {},
            activeColor: Colors.black,
          ),
          const SizedBox(width: 8.0),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.w500),
              ),
              Text(
                subtitle,
                style: TextStyle(fontSize: 14.0, color: Colors.grey.shade600),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAccessDaysInput() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400, width: 1.0),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: const TextField(
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          hintText: 'Value',
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 12.0),
        ),
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, String text, Color background, Color foreground, bool isAllow) {
    return Expanded(
      child: ElevatedButton(
        onPressed: () {
          Navigator.pop(context); // Close the consent screen
          if (isAllow) {
            print('Consent granted for $serviceName!');
          } else {
            print('Consent denied for $serviceName!');
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          padding: const EdgeInsets.symmetric(vertical: 14.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
            side: isAllow ? BorderSide.none : BorderSide(color: Colors.grey.shade400),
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