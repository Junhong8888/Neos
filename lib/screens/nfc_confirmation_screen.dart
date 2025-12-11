// lib/screens/nfc_confirmation_screen.dart
import 'package:flutter/material.dart';

class NfcConfirmationScreen extends StatelessWidget {
  const NfcConfirmationScreen({super.key});

  // Helper widget to simulate the signal arc lines (Reused from previous code)
  Widget _buildArcLine({
    required double size,
    required Color color,
    required double thickness,
    required bool visible,
  }) {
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

  // Recreates the custom NFC graphic
  Widget _buildNfcCustomGraphic() {
    const Color graphicColor = Color.fromARGB(255, 100, 100, 100); // Dark Gray

    return SizedBox(
      width: 200,
      height: 200,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // 1. The Waving Signal Lines (3 distinct arcs)
          _buildArcLine(size: 200, color: graphicColor, thickness: 8.0, visible: true),
          _buildArcLine(size: 160, color: graphicColor, thickness: 8.0, visible: true),
          _buildArcLine(size: 120, color: graphicColor, thickness: 8.0, visible: true),

          // 2. The Central Phone/NFC Reader Graphic
          Transform.translate(
            offset: const Offset(20, 0), // Adjust position for visual centering
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Phone Icon (Top Part)
                Container(
                  width: 55,
                  height: 90,
                  decoration: BoxDecoration(
                    border: Border.all(color: graphicColor, width: 3),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Center(
                    child: Text(
                      'NFC',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: graphicColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                // NFC Reader Bar (Bottom Part)
                Container(
                  width: 90,
                  height: 40,
                  decoration: BoxDecoration(
                    color: graphicColor,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        const Text(
                          'nFc',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                        Container(
                          width: 8,
                          height: 8,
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

          // 3. The Hand Graphic (Highly simplified)
          Positioned(
            right: 0,
            top: 80,
            child: Transform.rotate(
              angle: -0.25,
              child: Container(
                width: 25,
                height: 80,
                decoration: BoxDecoration(
                  color: graphicColor,
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Confirm Changes'),
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 1. Confirmation Message
              const Text(
                'Data Updated. Please tap your phone to your physical ID to securely synchronize and finalize changes.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18.0, color: Colors.black87, height: 1.5),
              ),
              const SizedBox(height: 50.0),

              // 2. NFC Graphic (Using the custom builder)
              Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100, // Light gray background for the circle
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.grey.shade300, // Light circle outline
                    width: 2,
                  ),
                ),
                child: Center(
                  child: _buildNfcCustomGraphic(),
                ),
              ),
              const SizedBox(height: 50.0),

              // 3. Dummy "NFC Success" Button (Replaces actual NFC sensor trigger)
              ElevatedButton.icon(
                onPressed: () {
                  // Simulate successful NFC tap.
                  // Return `true` to the caller so the previous screen can show a SnackBar/update state.
                  Navigator.pop(context, true);
                },
                icon: const Icon(Icons.check_circle_outline, color: Colors.white),
                label: const Text('Tap to Complete (Dummy NFC Success)'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 25),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}