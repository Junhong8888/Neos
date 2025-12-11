// lib/screens/nfc_scan_screen.dart
import 'package:flutter/material.dart';
import 'nfc_confirmation_screen.dart';

class NfcScanScreen extends StatelessWidget {
  const NfcScanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('NFC Scan'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const SizedBox(height: 20.0),

              // 1. Header Section
              _buildHeader(),
              const SizedBox(height: 40.0),

              // 2. NFC Icon/Animation Area
              Expanded(
                child: Center(
                  child: SizedBox(
                    height: 350,
                    child: _buildNfcScanArea(),
                  ),
                ),
              ),

              // 3. Bottom controls
              const SizedBox(height: 24.0),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Column(
                  children: [
                    ElevatedButton(
                      onPressed: () async {
                        // Open the confirmation screen and await the result.
                        final synced = await Navigator.push<bool>(
                          context,
                          MaterialPageRoute(builder: (_) => const NfcConfirmationScreen()),
                        );

                        // Return the result back to the caller (EditProfileScreen).
                        Navigator.pop(context, synced == true);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14.0),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
                      ),
                      child: const SizedBox(
                        width: double.infinity,
                        child: Center(child: Text('Simulate NFC Tap →')),
                      ),
                    ),
                    const SizedBox(height: 12.0),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context, false),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade200,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 14.0),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
                      ),
                      child: const SizedBox(
                        width: double.infinity,
                        child: Center(child: Text('Cancel')),
                      ),
                    ),
                    const SizedBox(height: 24.0),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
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
        ),
        SizedBox(height: 10.0),
        Text(
          'Scan NFC to Proceed',
          style: TextStyle(
            fontSize: 28.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildNfcScanArea() {
    const Color graphicColor = Color.fromARGB(255, 100, 100, 100); // Dark Gray

    return Container(
      width: 300,
      height: 300,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.grey.shade300, // Light circle outline
          width: 2,
        ),
      ),
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            _buildArcLine(size: 200, color: graphicColor, thickness: 8.0, visible: true),
            _buildArcLine(size: 160, color: graphicColor, thickness: 8.0, visible: true),
            _buildArcLine(size: 120, color: graphicColor, thickness: 8.0, visible: true),

            Transform.translate(
              offset: const Offset(30, 0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 65,
                    height: 110,
                    decoration: BoxDecoration(
                      border: Border.all(color: graphicColor, width: 3),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Center(
                      child: Text(
                        'NFC',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: graphicColor,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: 110,
                    height: 50,
                    decoration: BoxDecoration(
                      color: graphicColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          const Text('nFc',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w900, color: Colors.white)),
                          Container(
                            width: 10,
                            height: 10,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              right: 20,
              top: 100,
              child: Transform.rotate(
                angle: -0.25,
                child: Container(
                  width: 30,
                  height: 100,
                  decoration: BoxDecoration(
                    color: graphicColor,
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildArcLine({required double size, required Color color, required double thickness, required bool visible}) {
    return visible
        ? Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: color.withOpacity(0.5),
                width: thickness,
              ),
            ),
          )
        : const SizedBox.shrink();
  }
}