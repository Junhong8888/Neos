import 'package:flutter/material.dart';
// 1. Import the Report Missing Screen
import 'report_missing_screen.dart'; 

// Placeholder for screens that these settings might navigate to
class SettingsDetailScreen extends StatelessWidget {
  final String title;
  const SettingsDetailScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text('Placeholder for $title content'),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Note: The Bottom Navigation Bar will be controlled by the parent widget (NationalIDApp)
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const SizedBox(height: 20.0),
                
                // 1. Header (Consistent across screens)
                _buildHeader(),
                const SizedBox(height: 30.0),

                // 2. Settings Menu List
                _buildSettingsList(context),
                const SizedBox(height: 50.0),

                // 3. Log Out Button
                _buildLogoutButton(context),
                const SizedBox(height: 40.0),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: const <Widget>[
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

  Widget _buildSettingsList(BuildContext context) {
    return Column(
      children: [
        _buildMenuItem(context, 'Change PIN', 'A chronological timeline of every action you\'ve performed'),
        _buildDivider(),
        _buildMenuItem(context, 'Biometrics Settings', 'A chronological timeline of every action you\'ve performed'),
        _buildDivider(),
        _buildMenuItem(context, 'Manage Devices', 'A chronological timeline of every action you\'ve performed'),
        _buildDivider(),
        _buildMenuItem(context, 'Privacy Policy', 'A chronological timeline of every action you\'ve performed'),
        _buildDivider(),
        // Navigate to the specific Report Missing Screen
        _buildMenuItem(context, 'Report Missing', 'A chronological timeline of every action you\'ve performed', isLast: true),
      ],
    );
  }

  Widget _buildMenuItem(BuildContext context, String title, String subtitle, {bool isLast = false}) {
    return InkWell(
      onTap: () {
        if (title == 'Report Missing') {
          // Navigate to the specific Report Missing Screen
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ReportMissingScreen()),
          );
        } else {
          // Navigate to a generic detail screen (placeholder)
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => SettingsDetailScreen(title: title)),
          );
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontSize: 18.0, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4.0),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 14.0, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16.0, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(height: 1, color: Color.fromARGB(255, 209, 209, 209));
  }
  
  Widget _buildLogoutButton(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () {
        // Log out logic here.
        print('Logging Out...');
      },
      icon: const Icon(Icons.logout, size: 24.0, color: Colors.white),
      label: const Text(
        'Log Out',
        style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        padding: const EdgeInsets.symmetric(vertical: 14.0),
      ),
    );
  }
}