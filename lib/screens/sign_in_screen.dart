// lib/screens/sign_in_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/national_id_app.dart';
import 'package:flutter_application_1/screens/security_alerts.dart'; // <<< Import the utility function for the alert

// ----------------------------------------------------------------------
// 1. MAIN WIDGET: Converted to StatefulWidget to use initState for the alert
// ----------------------------------------------------------------------
class NationalDigitalIdSignIn extends StatefulWidget {
  const NationalDigitalIdSignIn({super.key});

  @override
  State<NationalDigitalIdSignIn> createState() => _NationalDigitalIdSignInState();
}

class _NationalDigitalIdSignInState extends State<NationalDigitalIdSignIn> {
  // Use a flag to ensure the dialog only shows once
  bool _alertShown = false; 

  @override
  void initState() {
    super.initState();
    
    // --- PUSH NOTIFICATION SIMULATION: Runs immediately on app startup ---
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_alertShown) {
        showSecurityAlertDialog(context); // Trigger the critical alert dialog
        _alertShown = true;
      }
    });
    // --------------------------------------------------------------------
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // 1. Header (National Digital ID)
              _buildHeader(), // Now calls the external helper
              
              const SizedBox(height: 120.0), 

              // 2. Sign In Text
              const Text(
                'Sign In',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8.0),

              // 3. Subtext
              const Text(
                'Enter your personal email',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16.0,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 32.0),

              // 4. Email Input Field
              _buildEmailTextField(),
              const SizedBox(height: 24.0),

              // 5. Continue Button
              _buildContinueButton(context),
              const SizedBox(height: 20.0),

              // 6. Terms and Privacy Policy
              _buildTermsAndPolicyText(),
            ],
          ),
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------------
// 2. HELPER WIDGETS (Defined outside the State class as in your original structure)
// ----------------------------------------------------------------------

Widget _buildHeader() {
  return Padding(
    padding: const EdgeInsets.only(top: 20.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.start, 
      children: const <Widget>[
        // Flag placeholder
        Text(
          '🇲🇾', 
          style: TextStyle(fontSize: 32.0), 
        ),
        SizedBox(width: 8.0),
        
        // Title Text
        Text(
          'Neos ID',
          style: TextStyle(
            fontSize: 24.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
}

Widget _buildEmailTextField() {
  return TextField(
    keyboardType: TextInputType.emailAddress,
    decoration: InputDecoration(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(
          color: Colors.black, 
          width: 1.5,
        ),
      ),
      hintText: 'staffid@masairline.com', 
      contentPadding: const EdgeInsets.symmetric(
        vertical: 16.0, 
        horizontal: 12.0
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(
          color: Colors.black, 
          width: 1.5,
        ),
      ),
    ),
  );
}

Widget _buildContinueButton(BuildContext context) {
  return ElevatedButton(
    onPressed: () {
      // Simulate successful sign-in
      // Navigate to the main app screen (NationalIDApp) and clear the stack.
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          // NationalIDApp is the widget that contains the fixed NavBar
          builder: (context) => const NationalIDApp(), 
        ),
      );
    },
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
      minimumSize: const Size(double.infinity, 50),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
      padding: const EdgeInsets.symmetric(vertical: 14.0),
    ),
    child: const Text(
      'Continue',
      style: TextStyle(
        fontSize: 18.0,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}

Widget _buildTermsAndPolicyText() {
  return RichText(
    textAlign: TextAlign.center,
    text: TextSpan(
      style: const TextStyle(
        fontSize: 14.0,
        color: Colors.grey,
      ),
      children: <TextSpan>[
        const TextSpan(
          text: 'By clicking continue, you agree to our ',
        ),
        // Terms of Service (Tappable part)
        const TextSpan(
          text: 'Terms of Service',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        const TextSpan(
          text: ' and ',
        ),
        // Privacy Policy (Tappable part)
        const TextSpan(
          text: 'Privacy Policy',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    ),
  );
}