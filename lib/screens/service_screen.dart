// lib/screens/services_screen.dart

import 'package:flutter/material.dart';
import '../widgets/service_card.dart'; 
import 'consent_review_screen.dart'; // Import the target screen

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  final List<String> _filters = ['All', 'Financial', 'Healthcare', 'Government', 'Utility', 'Other'];
  String _selectedFilter = 'All';

  // --- NAVIGATION HANDLER ---
  void _navigateToConsentReview(String serviceTitle) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ConsentReviewScreen(serviceName: serviceTitle),
      ),
    );
  }
  // -------------------------
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const SizedBox(height: 20.0),
                _buildHeader(),
                const SizedBox(height: 16.0),
                const Text(
                  'Services',
                  style: TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16.0),
                _buildSearchBar(),
                const SizedBox(height: 16.0),
                _buildFilterTabs(),
                const SizedBox(height: 24.0),
                
                // Service List: Pass the navigation handler to each card
                ServiceCard(
                  title: 'National Bank',
                  category: 'Financial',
                  daysAgo: '45 days',
                  status: 'Active',
                  statusColor: Colors.green,
                  dataAccessList: const ['Name', 'Address', 'ID Number', 'DOB'],
                  onAcceptPressed: _navigateToConsentReview, // <<< CONNECTION MADE HERE
                ),
                ServiceCard(
                  title: 'Health Portal',
                  category: 'Healthcare',
                  daysAgo: '12 days',
                  status: 'Active',
                  statusColor: Colors.green,
                  dataAccessList: const ['Name', 'Address', 'ID Number', 'Health'],
                  onAcceptPressed: _navigateToConsentReview, // <<< CONNECTION MADE HERE
                ),
                ServiceCard(
                  title: 'Gov Services',
                  category: 'Government',
                  daysAgo: '89 days',
                  status: 'Expired',
                  statusColor: Colors.red,
                  dataAccessList: const ['Name', 'Address', 'ID Number'],
                  onAcceptPressed: _navigateToConsentReview, // <<< CONNECTION MADE HERE
                ),
                
                const SizedBox(height: 100.0), 
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  // --- Helper Methods (unchanged from previous steps) ---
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

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: const TextField(
        decoration: InputDecoration(
          hintText: 'Search Services',
          border: InputBorder.none,
          suffixIcon: Icon(Icons.search, color: Colors.grey),
          contentPadding: EdgeInsets.symmetric(vertical: 14.0),
        ),
      ),
    );
  }

  Widget _buildFilterTabs() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        itemBuilder: (context, index) {
          final filter = _filters[index];
          final isSelected = filter == _selectedFilter;
          
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: FilterChip(
              label: Text(filter),
              selected: isSelected,
              onSelected: (bool selected) {
                setState(() {
                  if (selected) {
                    _selectedFilter = filter;
                  }
                });
              },
              selectedColor: Colors.black,
              backgroundColor: Colors.grey.shade200,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.0),
                side: BorderSide(
                  color: isSelected ? Colors.black : Colors.grey.shade300,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
            ),
          );
        },
      ),
    );
  }
}