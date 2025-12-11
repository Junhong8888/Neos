// lib/screens/report_status_screen.dart (MODIFIED for Download Report Dialog)

import 'package:flutter/material.dart';

// --- Existing: Actions Taken Dialog Widget Definition ---
class ActionsTakenDialog extends StatelessWidget {
  const ActionsTakenDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      contentPadding: const EdgeInsets.all(20.0),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green.shade700, size: 30.0),
              const SizedBox(width: 10.0),
              const Text(
                'Actions Taken',
                style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 15.0),
          const Text(
            '• Digital ID suspended immediately\n• All tokens revoked (12 tokens)\n• Connected services notified (8 services)\n• Police report filed: PR20241210-1234\n• NRD notification sent successfully',
            style: TextStyle(fontSize: 15.0, height: 1.5),
          ),
          const SizedBox(height: 20.0),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14.0),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
            ),
            child: const Text('Next'),
          ),
        ],
      ),
    );
  }
}
// ------------------------------------

// --- NEW: Report Downloaded Dialog Widget Definition ---
class ReportDownloadedDialog extends StatelessWidget {
  const ReportDownloadedDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      contentPadding: const EdgeInsets.all(20.0),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start, // Align content left
        children: <Widget>[
          Row(
            children: [
              // Icon style from screenshot (check in a box)
              Icon(Icons.check_box, color: Colors.black, size: 30.0), 
              const SizedBox(width: 10.0),
              const Text(
                'Report Downloaded',
                style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 15.0),
          const Text(
            'Report can be viewed in phone\'s\nDownloads Folder',
            style: TextStyle(fontSize: 16.0, color: Colors.black87),
          ),
          const SizedBox(height: 20.0),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              style: TextButton.styleFrom(
                backgroundColor: Colors.grey.shade300,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
              ),
              child: const Text('Done', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}
// ------------------------------------


class ReportStatusScreen extends StatefulWidget {
  const ReportStatusScreen({super.key});

  @override
  State<ReportStatusScreen> createState() => _ReportStatusScreenState();
}

class _ReportStatusScreenState extends State<ReportStatusScreen> {
  
  // Method to show the initial 'Actions Taken' dialog
  void _showActionsTakenDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return const ActionsTakenDialog();
      },
    );
  }

  // Method to show the 'Report Downloaded' dialog
  void _showReportDownloadedDialog() {
    showDialog(
      context: context,
      barrierDismissible: true, // Can close by tapping outside
      builder: (BuildContext context) {
        return const ReportDownloadedDialog();
      },
    );
  }

  @override
  void initState() {
    super.initState();
    // Schedule the initial dialog to appear
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showActionsTakenDialog();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Report Status', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                // ... (Header, Success Banner, Reference Numbers, Next Steps sections are unchanged)
                _buildHeader(),
                const SizedBox(height: 8.0),
                const Text(
                  'Report Status',
                  style: TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20.0),

                _buildSuccessBanner(),
                const SizedBox(height: 30.0),

                _buildReferenceNumbers(),
                const SizedBox(height: 40.0),

                const Text(
                  'Next Steps',
                  style: TextStyle(fontSize: 22.0, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16.0),

                _buildNextStep(
                  '1. Visit Police Station Within 24 Hours',
                  'Bring the police report number (PR20241210-1234) to your nearest police station to complete your official report.',
                ),
                _buildNextStep(
                  '2. Apply for Replacement IC',
                  'Visit any JPN (Jabatan Pendaftaran Negara) office or use the MyJPJ mobile app to apply for a new IC card.',
                ),
                _buildNextStep(
                  '3. Monitor Activity',
                  "We'll notify you immediately of any attempted usage of your reported IC. Check the app regularly for updates.",
                ),
                const SizedBox(height: 40.0),

                // Action Buttons (MODIFIED to link Download button to new dialog)
                _buildActionButtons(context),
                const SizedBox(height: 100.0),
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  // ... (All other helper methods like _buildHeader, _buildSuccessBanner, _buildReferenceNumbers, _buildReferenceField, _buildNextStep are unchanged)

  // Only the Action Buttons section needs modification to link the Download button
  Widget _buildActionButtons(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OutlinedButton(
          onPressed: _showReportDownloadedDialog, // <<< CALLS THE NEW DIALOG METHOD
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(vertical: 14.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
            side: const BorderSide(color: Colors.black),
          ),
          child: const Text('Download Report (PDF)', style: TextStyle(fontSize: 18.0)),
        ),
        const SizedBox(height: 10.0),
        ElevatedButton(
          onPressed: () {
            // Navigate back to the Profile screen (first screen in the navigation stack)
            Navigator.popUntil(context, (route) => route.isFirst); 
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.grey.shade300,
            foregroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(vertical: 14.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
          ),
          child: const Text('Back to Profile', style: TextStyle(fontSize: 18.0)),
        ),
      ],
    );
  }
  
  // ... (The rest of the helper methods are defined here but omitted for brevity)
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

  Widget _buildSuccessBanner() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: Colors.blue.shade700, size: 24.0),
          const SizedBox(width: 10.0),
          const Expanded(
            child: Text(
              'Report Submitted Successfully\nYour IC has been reported as lost/stolen. Your digital identity is now protected.',
              style: TextStyle(fontSize: 15.0, height: 1.4),
            ),
          ),
          const Icon(Icons.close, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildReferenceNumbers() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Reference Number',
          style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16.0),
        _buildReferenceField('Police Report Number', 'PR20241210-1234'),
        const SizedBox(height: 16.0),
        _buildReferenceField('Case Reference Number', 'CASE-2024-5678'),
      ],
    );
  }

  Widget _buildReferenceField(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 16.0, color: Colors.grey),
        ),
        const SizedBox(height: 8.0),
        TextField(
          readOnly: true,
          controller: TextEditingController(text: value),
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          ),
        ),
      ],
    );
  }

  Widget _buildNextStep(String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4.0),
          Text(
            description,
            style: const TextStyle(fontSize: 15.0, height: 1.4, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}