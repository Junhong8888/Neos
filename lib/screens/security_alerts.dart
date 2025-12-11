// security_alerts.dart
import 'package:flutter/material.dart';

void showSecurityAlertDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false, // User must press the button
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
        ),
        titlePadding: EdgeInsets.zero,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        
        title: Container(
          padding: const EdgeInsets.symmetric(vertical: 20.0),
          decoration: BoxDecoration(
            color: Colors.red.shade700,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(15.0),
              topRight: Radius.circular(15.0),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.security_update_warning, color: Colors.white, size: 30),
              SizedBox(width: 10),
              Text(
                'CRITICAL SECURITY ALERT',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18.0,
                ),
              ),
            ],
          ),
        ),
        
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SizedBox(height: 10.0),
            // The fixed message you requested
            Text(
              'Unauthorized Access Detected:',
              style: TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.bold,
                color: Colors.red.shade900,
              ),
            ),
            const SizedBox(height: 5.0),
            const Text(
              'Your digital identity tokens were accessed 5 minutes ago from an unknown location. Immediate action is required to prevent fraud.',
              style: TextStyle(
                fontSize: 15.0,
                height: 1.4,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20.0),
            
            // Action Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close dialog
                  // In a real app, you would navigate to the ReportMissingFormScreen here.
                  print("ACTION TAKEN: Navigating to Report Missing Form...");
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal.shade700,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: const Text(
                  'Review & Report Now',
                  style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}