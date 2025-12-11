import 'package:flutter/material.dart';
import 'nfc_confirmation_screen.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const SizedBox(height: 20.0),

                // Header
                _buildHeader(),
                const SizedBox(height: 30.0),

                // Title
                const Text(
                  'Edit Profile Information',
                  style: TextStyle(
                    fontSize: 26.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30.0),

                // Read-Only Profile Info
                _buildReadOnlyProfileDetails(),
                const SizedBox(height: 30.0),

                // Editable Data Categories
                _buildEditableCategory(
                  context,
                  title: 'Health Data',
                  subtitle: 'Blood Type, Allergies, Emergency',
                  // Pass the custom form content for Health Data
                  formFields: _buildHealthDataFields(),
                ),
                const SizedBox(height: 16.0),
                
                _buildEditableCategory(
                  context,
                  title: 'My JPJ',
                  subtitle: 'Driving License',
                  // Pass the custom form content for My JPJ
                  formFields: _buildJPJDataFields(),
                ),
                const SizedBox(height: 16.0),

                _buildEditableCategory(
                  context,
                  title: 'Tax & Social Security',
                  subtitle: 'LHDN, EPF, SOSCO',
                  // Pass the custom form content for Tax & Social Security
                  formFields: _buildTaxDataFields(),
                ),
                const SizedBox(height: 40.0),

                // Back Button
                _buildBackButton(context),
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

  Widget _buildReadOnlyProfileDetails() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text('Full Name : Jane Lee Xiao Wen', style: TextStyle(fontSize: 16)),
          Divider(height: 30),
          Text('ID Number: 123456-78-9012', style: TextStyle(fontSize: 16)),
          Divider(height: 30),
          Text('Email: jane.lee1234@gmail.com', style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }

  // Generic Widget for Editable Categories (Health, Tax, etc.)
  Widget _buildEditableCategory(
    BuildContext context, {
    required String title,
    required String subtitle,
    required List<Widget> formFields,
  }) {
    return InkWell(
      onTap: () {
        // Show the modal dialog when tapped
        showModalBottomSheet(
          context: context,
          isScrollControlled: true, // Allows the sheet to take up more screen space
          builder: (context) => EditDetailModal(
            title: title,
            formFields: formFields,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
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

  // --- Form Field Builders ---

  List<Widget> _buildHealthDataFields() {
    return [
      _buildFormRow('Blood Type', isDropdown: true, hint: 'Select'),
      _buildFormRow('Allergies'),
      _buildFormRow('Emergency Contact'),
    ];
  }

  List<Widget> _buildJPJDataFields() {
    return [
      _buildFormRow('Driving License Number'),
      _buildFormRow('Expiry Date'),
    ];
  }

  // Based on Screenshot 2025-12-11 001603.png
  List<Widget> _buildTaxDataFields() {
    return [
      _buildFormRow('LHDN', isDropdown: true, hint: 'Value'),
      _buildFormRow('EPF', hint: 'Value'),
      _buildFormRow('SOSCO', hint: 'Value'),
    ];
  }

  Widget _buildFormRow(String label, {bool isDropdown = false, String hint = ''}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
          const SizedBox(height: 8.0),
          isDropdown
              ? DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    border: const OutlineInputBorder(),
                    hintText: hint,
                  ),
                  items: const [
                    DropdownMenuItem(value: 'A', child: Text('A')),
                    DropdownMenuItem(value: 'B', child: Text('B')),
                    DropdownMenuItem(value: 'O', child: Text('O')),
                  ],
                  onChanged: (value) {},
                  hint: Text(hint),
                )
              : TextField(
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    border: const OutlineInputBorder(),
                    hintText: hint,
                  ),
                ),
        ],
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.pop(context); 
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        padding: const EdgeInsets.symmetric(vertical: 14.0),
      ),
      child: const Text(
        'Back',
        style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
      ),
    );
  }
}

// =======================================================
// NEW WIDGET: EditDetailModal (The pop-up message)
// =======================================================

class EditDetailModal extends StatelessWidget {
  final String title;
  final List<Widget> formFields;

  const EditDetailModal({
    super.key,
    required this.title,
    required this.formFields,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // Ensure the modal takes up a good portion of the screen
      height: MediaQuery.of(context).size.height * 0.75, 
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
      ),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Modal Header (Title and Close Button)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 22.0, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const Divider(height: 20),
          
          // Form Fields (Scrollable area)
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: formFields,
              ),
            ),
          ),
          
          const SizedBox(height: 16.0),

          // Save Button
          ElevatedButton(
               onPressed: () {
                  print('$title data save initiated.');
                  
              // 1. Close the bottom sheet (EditDetailModal)
                  Navigator.pop(context); 

              // 2. Navigate immediately to the NFC confirmation step
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const NfcConfirmationScreen()),
              );
               },
            child: const Text('Save', style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}