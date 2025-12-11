import 'package:flutter/material.dart';
import 'edit_profile_screen.dart';
import 'dynamic_qrCode_screen.dart';

class MyIdScreen extends StatefulWidget {
  const MyIdScreen({super.key});

  @override
  State<MyIdScreen> createState() => _MyIdScreenState();
}

class _MyIdScreenState extends State<MyIdScreen> {
  bool _isFrontSelected = true;

  // Controller passed to the QRImage screen
  late final TextEditingController _qrController;

  // Example front/back data (replace with real data)
  final String _frontData = 'https://example.com/front';
  final String _backData = 'https://example.com/back';

  @override
  void initState() {
    super.initState();
    _qrController = TextEditingController(text: _frontData);
  }

  @override
  void dispose() {
    _qrController.dispose();
    super.dispose();
  }

  void _setSelection(bool isFront) {
    setState(() {
      _isFrontSelected = isFront;
      _qrController.text = isFront ? _frontData : _backData;
    });
  }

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
                const SizedBox(height: 24.0),

                // Toggle
                _buildToggleButtons(context),
                const SizedBox(height: 20.0),

                // ID card placeholder (fixed height so it works inside a ScrollView)
                _buildIdCardPlaceholder(),
                const SizedBox(height: 40.0),

                const Text(
                  'Profile Information',
                  style: TextStyle(
                    fontSize: 22.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16.0),

                // Profile details
                _buildProfileDetails(),
                const SizedBox(height: 32.0),

                // Action buttons
                _buildActionButton('Dynamic QR Code', isPrimary: true),
                const SizedBox(height: 16.0),
                _buildActionButton('Edit Profile', isPrimary: false),
                const SizedBox(height: 40.0),
              ],
            ),
          ),
        ),
      ),
    );
  }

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

  Widget _buildToggleButtons(BuildContext context) {
    // Use decoration with color; do NOT also use Container.color
    return Container(
      padding: const EdgeInsets.all(4.0),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(30.0),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => _setSelection(true),
              child: _buildToggleContent('Front', isSelected: _isFrontSelected),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => _setSelection(false),
              child: _buildToggleContent('Back', isSelected: !_isFrontSelected),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleContent(String text, {required bool isSelected}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : Colors.transparent,
        borderRadius: BorderRadius.circular(30.0),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.black : Colors.grey.shade600,
          ),
        ),
      ),
    );
  }

  Widget _buildIdCardPlaceholder() {
    final String cardText = _isFrontSelected
        ? 'KAD PENGENALAN MALAYSIA - FRONT VIEW'
        : 'KAD PENGENALAN MALAYSIA - BACK VIEW (ADDRESS/BARCODE)';
    final Color cardColor = _isFrontSelected ? Colors.blue.shade100 : Colors.green.shade100;

    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: Colors.grey.shade300, width: 1),
      ),
      child: Center(
        child: Text(
          cardText,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 14,
            fontWeight: FontWeight.bold,
            shadows: [Shadow(blurRadius: 5, color: Colors.white)],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileDetails() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12.0),
      ),
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Column(
        children: [
          _buildProfileRow('Full Name', 'Jane Lee Xiao Wen'),
          _buildDivider(),
          _buildProfileRow('ID Number', '123456-78-9012'),
          _buildDivider(),
          _buildProfileRow('Date of Birth', '01/15/1990'),
          _buildDivider(),
          _buildProfileRow('Email', 'jane.lee1234@gmail.com', isLast: true),
        ],
      ),
    );
  }

  Widget _buildProfileRow(String label, String value, {bool isLast = false}) {
    return Padding(
      padding: EdgeInsets.only(top: 8.0, bottom: isLast ? 8.0 : 0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: RichText(
          text: TextSpan(
            style: const TextStyle(fontSize: 16.0, color: Colors.black, height: 1.5),
            children: <TextSpan>[
              TextSpan(text: '$label: ', style: TextStyle(color: Colors.grey.shade700)),
              TextSpan(text: value, style: const TextStyle(fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 8.0),
      child: Divider(height: 1, color: Color.fromARGB(255, 209, 209, 209)),
    );
  }

  Widget _buildActionButton(String text, {required bool isPrimary}) {
    return ElevatedButton(
      onPressed: () {
        if (text == 'Dynamic QR Code') {
          // Navigate to your QRImage screen and pass the controller.
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => QRImage(_qrController)),
          );
        } else if (text == 'Edit Profile') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const EditProfileScreen()),
          );
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isPrimary ? Colors.black : Colors.white,
        foregroundColor: isPrimary ? Colors.white : Colors.black,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
          side: isPrimary ? BorderSide.none : const BorderSide(color: Colors.black, width: 1.5),
        ),
        padding: const EdgeInsets.symmetric(vertical: 14.0),
      ),
      child: Text(text, style: const TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold)),
    );
  }
}