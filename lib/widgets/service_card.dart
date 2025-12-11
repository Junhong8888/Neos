// lib/widgets/service_card.dart

import 'package:flutter/material.dart';

// Define a type for the callback when Accept is pressed
typedef AcceptCallback = void Function(String serviceTitle); 

class ServiceCard extends StatelessWidget {
  final String title;
  final String category;
  final String daysAgo;
  final String status;
  final Color statusColor;
  final List<String> dataAccessList;
  final AcceptCallback onAcceptPressed; // <<< NEW REQUIRED FIELD
  
  const ServiceCard({
    super.key,
    required this.title,
    required this.category,
    required this.daysAgo,
    required this.status,
    required this.statusColor,
    required this.dataAccessList,
    required this.onAcceptPressed, // <<< ADDED TO CONSTRUCTOR
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
        side: BorderSide(
          color: status == 'Active' ? Colors.green.shade300 : Colors.red.shade300,
          width: 1.5
        ),
      ),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row 1: Title, Category, Status
            Row(
              children: [
                Icon(
                  title.contains('Bank') ? Icons.account_balance : Icons.local_hospital,
                  color: Colors.grey.shade700,
                ),
                const SizedBox(width: 8.0),
                Expanded(
                  child: Text(
                    '$title\n$category • $daysAgo ago',
                    style: const TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
                  ),
                ),
                _buildStatusBadge(),
              ],
            ),
            const SizedBox(height: 12.0),

            // Row 2: Data Access Tags
            Wrap(
              spacing: 8.0,
              runSpacing: 4.0,
              children: dataAccessList.map(_buildDataTag).toList(),
            ),
            const SizedBox(height: 16.0),

            // Row 3: Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // MODIFIED: 'Accept' button calls the external callback
                _buildActionButton('Accept', Colors.black, Colors.white, () => onAcceptPressed(title)), 
                _buildActionButton('Manage', Colors.grey.shade300, Colors.black, () {}),
                _buildActionButton('Decline', Colors.grey.shade300, Colors.black, () {}),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
      decoration: BoxDecoration(
        color: statusColor,
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Text(
        status,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 14.0,
        ),
      ),
    );
  }

  Widget _buildDataTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
      decoration: BoxDecoration(
        color: Colors.brown.shade100,
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.brown,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // MODIFIED: Accepts an optional onTap function
  Widget _buildActionButton(String text, Color background, Color foreground, [VoidCallback? onTap]) {
    // Logic to ensure 'Accept' button has unique styling (black background)
    final btnBackground = text == 'Accept' ? Colors.black : Colors.grey.shade300;
    final btnForeground = text == 'Accept' ? Colors.white : Colors.black;

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: OutlinedButton(
          onPressed: onTap ?? () { print('$text button pressed for $title'); },
          style: OutlinedButton.styleFrom(
            backgroundColor: btnBackground,
            foregroundColor: btnForeground,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
            side: BorderSide(color: Colors.grey.shade400),
            padding: const EdgeInsets.symmetric(vertical: 10.0),
          ),
          child: Text(text),
        ),
      ),
    );
  }
}