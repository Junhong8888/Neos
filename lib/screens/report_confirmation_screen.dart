import 'package:flutter/material.dart';

class ReportConfirmationScreen extends StatelessWidget {
  const ReportConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the status bar height for app bar padding
    final double statusBarHeight = MediaQuery.of(context).padding.top;

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        // Transparent AppBar but we hide the back button for a clear success funnel
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false, // Hide back button
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Push content down below the status bar
            SizedBox(height: statusBarHeight + kToolbarHeight),
            
            // Success Icon
            const Icon(
              Icons.check_circle_outline,
              color: Colors.green,
              size: 80.0,
            ),
            const SizedBox(height: 20.0),

            // Main Title
            const Text(
              'Report Confirmed',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28.0,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 10.0),

            // Subtitle
            const Text(
              'Your digital identity has been successfully frozen.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16.0,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 40.0),

            // Next Steps Box
            _buildNextStepsBox(),
            const SizedBox(height: 40.0),

            // Primary Action Button: Go to Home
            _buildGoHomeButton(context),
            const SizedBox(height: 20.0),

            // Secondary Action: Contact Support (Optional)
            _buildContactSupportButton(),
          ],
        ),
      ),
      // Keep the Bottom Navigation Bar visible for quick access
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.teal.shade700,
        unselectedItemColor: Colors.grey,
        currentIndex: 0, // Highlight Home
        onTap: (index) {
          // Implement actual navigation logic here if needed
          print('Bottom bar item $index tapped');
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.credit_card), label: 'My ID'),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: 'Services'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  // --- Helper Widgets for Confirmation Screen ---

  Widget _buildNextStepsBox() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: Colors.blue.shade300, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'What happens next:',
            style: TextStyle(
              fontSize: 18.0,
              fontWeight: FontWeight.bold,
              color: Colors.blueGrey,
            ),
          ),
          const Divider(height: 16, thickness: 1.0, color: Colors.blue),
          _buildStepItem('Authorities Notified', 'Police report filed and relevant departments are alerted.'),
          _buildStepItem('Tokens Revoked', 'All active tokens (including the 12 specified) are now invalid.'),
          _buildStepItem('Temporary ID', 'A temporary digital ID will be available in your account within 24 hours.'),
        ],
      ),
    );
  }

  Widget _buildStepItem(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check, color: Colors.green.shade700, size: 20),
          const SizedBox(width: 10.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.0),
                ),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 14.0, color: Colors.grey.shade700),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGoHomeButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        // Clear navigation stack and go to the Home screen (or My ID screen)
        Navigator.of(context).popUntil((route) => route.isFirst);
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.teal.shade700,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        padding: const EdgeInsets.symmetric(vertical: 14.0),
      ),
      child: const Text(
        'Go to Home',
        style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
      ),
    );
  }
  
  Widget _buildContactSupportButton() {
    return TextButton(
      onPressed: () {
        print('Contact Support pressed');
        // Implement call/chat support logic
      },
      child: Text(
        'Contact Support',
        style: TextStyle(
          fontSize: 16.0,
          color: Colors.teal.shade700,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}