import 'package:flutter/material.dart';
//import 'MyIdScreen.dart';
import 'profile_screen.dart';
//import 'home_screen.dart';
import 'service_screen.dart';
import 'MyIdScreen.dart';

// Import your screen files here (e.g., screens/pass_logs_screen.dart)
// For this example, we'll use simple Placeholder widgets for other tabs.
// --- Placeholder for the 'Services' (Pass Logs) Screen Content ---
// You would replace this with the full code for the screen shown in your image.


// --- Data Model for a Log Entry ---
enum LogStatus { success, denied }

class LogEntry {
  final String appName;
  final String time;
  final LogStatus status;
  final String details;
  final IconData appIcon;
  final Color statusColor;

  LogEntry({
    required this.appName,
    required this.time,
    required this.status,
    required this.details,
    required this.appIcon,
    required this.statusColor,
  });
}

// --- List of Dummy Data ---
final List<LogEntry> todayLogs = [
  LogEntry(
    appName: 'National Bank',
    time: '2:45 PM',
    status: LogStatus.success,
    details: 'Accessed: Name, Address, ID Number',
    appIcon: Icons.account_balance,
    statusColor: Colors.green.shade100,
  ),
  LogEntry(
    appName: 'Shopping App',
    time: '11:20 AM',
    status: LogStatus.success,
    details: 'Accessed: Name, Email, Phone',
    appIcon: Icons.shopping_cart_outlined,
    statusColor: Colors.green.shade100,
  ),
  LogEntry(
    appName: 'Social App',
    time: '9:15 AM',
    status: LogStatus.denied,
    details: 'Requested: DOB, Address - User denied',
    appIcon: Icons.stay_primary_portrait,
    statusColor: Colors.red.shade100,
  ),
];

final List<LogEntry> yesterdayLogs = [
  // Add some more dummy data for the 'Yesterday' section
  LogEntry(
    appName: 'Utility Service',
    time: '4:00 PM',
    status: LogStatus.success,
    details: 'Accessed: Address, Utility Account',
    appIcon: Icons.lightbulb_outline,
    statusColor: Colors.green.shade100,
  ),
];


// --- The Pass Logs Screen Widget ---
class PassLogsScreen extends StatelessWidget {
  const PassLogsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: 20.0),
              
              // 1. Header
              const Text(
                '🇲🇾 Neos ID',
                style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4.0),
              const Text(
                'History',
                style: TextStyle(fontSize: 28.0, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20.0),

              // 2. Search Bar
              _buildSearchBar(),
              const SizedBox(height: 20.0),

              // 3. Filter Buttons
              _buildFilterButtons(),
              const SizedBox(height: 20.0),

              // 4. Log List (Scrollable)
              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero, // Remove default list padding
                  children: [
                    // Today Section
                    _buildDateHeader('Today'),
                    ...todayLogs.map((log) => _buildLogItem(log)),
                    
                    // Yesterday Section
                    const SizedBox(height: 16.0),
                    _buildDateHeader('Yesterday'),
                    ...yesterdayLogs.map((log) => _buildLogItem(log)),
                    
                    const SizedBox(height: 100), // Space for navbar clearance
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: const TextField(
        decoration: InputDecoration(
          hintText: 'Search Logs',
          border: InputBorder.none,
          prefixIcon: Icon(Icons.search, color: Colors.grey),
          contentPadding: EdgeInsets.symmetric(vertical: 14.0),
        ),
      ),
    );
  }

  Widget _buildFilterButtons() {
    // Scrollable Row for the filter pills
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildFilterPill('All', isSelected: true),
          _buildFilterPill('Today'),
          _buildFilterPill('Last week'),
          _buildFilterPill('Last Month'),
          _buildFilterPill('Last Year'),
        ],
      ),
    );
  }

  Widget _buildFilterPill(String text, {bool isSelected = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 8.0),
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: isSelected ? Colors.black : Colors.white,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(
          color: isSelected ? Colors.black : Colors.grey.shade300,
          width: 1.5,
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _buildDateHeader(String date) {
    return Padding(
      padding: const EdgeInsets.only(top: 10.0, bottom: 8.0),
      child: Text(
        date,
        style: const TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildLogItem(LogEntry log) {
    final bool isSuccess = log.status == LogStatus.success;
    
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: log.statusColor, // Use the light green/red color
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: isSuccess ? Colors.green.shade400 : Colors.red.shade400, // Border color
          width: 1.0,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // Icon and App Name
          Icon(
            log.appIcon,
            color: isSuccess ? Colors.green.shade800 : Colors.red.shade800,
            size: 24.0,
          ),
          const SizedBox(width: 12.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  log.appName,
                  style: const TextStyle(
                    fontSize: 17.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4.0),
                // Status Line
                Row(
                  children: [
                    Icon(
                      isSuccess ? Icons.check_circle : Icons.cancel,
                      color: isSuccess ? Colors.green.shade800 : Colors.red.shade800,
                      size: 16.0,
                    ),
                    const SizedBox(width: 4.0),
                    Text(
                      isSuccess ? 'Data Access - Read' : 'Request Denied',
                      style: TextStyle(
                        color: isSuccess ? Colors.green.shade800 : Colors.red.shade800,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4.0),
                // Details
                Text(
                  log.details,
                  style: TextStyle(
                    fontSize: 14.0,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
          
          // Time Stamp
          Text(
            log.time,
            style: const TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}


class NationalIDApp extends StatefulWidget {
  const NationalIDApp({super.key});

  @override
  State<NationalIDApp> createState() => _NationalIDAppState();
}

class _NationalIDAppState extends State<NationalIDApp> {
  // 1. Single Definition for the State Variable
  int _selectedIndex = 0; // Start at Home (Index 0)

  // 2. Single Definition for the Widget List (Use 'late' for initialization in initState)
  // MUST NOT be static const, as it contains a non-const widget (HomeScreen with callback)
  late final List<Widget> _widgetOptions;

  // Function to switch directly to the 'Services' tab (Index 2)
  void _goToServicesTab() {
    setState(() {
      _selectedIndex = 2; // Services tab index
    });
  }

  // Initialize the widget list inside initState
  @override
  void initState() {
    super.initState();
    
    // Initialize _widgetOptions and pass the required callback!
    _widgetOptions = <Widget>[
      // Index 0: Home -> CORRECTLY passing the callback function
      // NOTE: NO 'const' here for this specific call
      const ServicesScreen(),
      
      // Index 1: My ID
      const MyIdScreen(),
      
      // Index 2: Services
      const PassLogsScreen(), 
      
      // Index 3: Profile
      const ProfileScreen(),
    ];
    
    // You can remove your initial default index line here, as we set it to 0 above
  }

  // 3. Function to update the selected index when a tab is tapped
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The body changes based on the selected tab index
      body: Center(
        // IMPORTANT: Use the instance variable initialized in initState
        child: _widgetOptions.elementAt(_selectedIndex), 
      ),
      
      // The fixed Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        // ... (Navigation bar items are correct)
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.credit_card_outlined), label: 'My ID'),
          BottomNavigationBarItem(icon: Icon(Icons.work_outline), label: 'History'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
        
        // Configuration for appearance
        currentIndex: _selectedIndex, 
        selectedItemColor: Colors.green[700], 
        unselectedItemColor: Colors.grey, 
        onTap: _onItemTapped, 
        showUnselectedLabels: true, 
      ),
    );
  }
}




// ----------------------------------------------------------------
// NOTE: You would run the app using this setup in your main.dart:
//
// void main() {
//   runApp(const MaterialApp(home: NationalIDApp()));
// }
// ----------------------------------------------------------------