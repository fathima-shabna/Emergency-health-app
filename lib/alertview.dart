// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:vitasafe/login_api.dart';
// import 'package:vitasafe/reg_api.dart';

// class AlertViewPage extends StatefulWidget {
//   const AlertViewPage({super.key});

//   @override
//   State<AlertViewPage> createState() => _AlertViewPageState();
// }

// class _AlertViewPageState extends State<AlertViewPage> {
//   bool isLoading = true;
//   List alerts = [];





//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("View Alerts"),
//         backgroundColor: Colors.blueGrey,
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : alerts.isEmpty
//               ? const Center(
//                   child: Text(
//                     "No alerts found.",
//                     style: TextStyle(fontSize: 16),
//                   ),
//                 )
//               : ListView.builder(
//                   itemCount: alerts.length,
//                   itemBuilder: (context, index) {
//                     final alert = alerts[index];
//                     return Card(
//                       margin: const EdgeInsets.all(10),
//                       child: ListTile(
//                         leading: const Icon(Icons.warning, color: Colors.blueAccent),
//                         title: Text(alert['alert_title'] ?? 'Emergency Alert'),
//                         subtitle: Text(alert['description'] ?? 'No description'),
//                       ),
//                     );
//                   },
//                 ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:vitasafe/login_api.dart';
import 'package:vitasafe/reg_api.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';

class AlertViewPage extends StatefulWidget {
  const AlertViewPage({super.key});

  @override
  State<AlertViewPage> createState() => _AlertViewPageState();
}

class _AlertViewPageState extends State<AlertViewPage> {
  bool isLoading = true;
  List alerts = [];
  final Dio dio = Dio();
  bool _isRefreshing = false;

  @override
  void initState() {
    super.initState();
    _fetchAlerts();
  }

  Future<void> _fetchAlerts() async {
    setState(() {
      _isRefreshing = true;
    });

    try {
      // Replace with your actual API endpoint
      final response = await dio.get("$baseurl/alerts");
      
      if (response.statusCode == 200) {
        setState(() {
          alerts = response.data['alerts'] ?? [];
          isLoading = false;
          _isRefreshing = false;
        });
      } else {
        setState(() {
          isLoading = false;
          _isRefreshing = false;
        });
      }
    } catch (e) {
      debugPrint("Error fetching alerts: $e");
      setState(() {
        isLoading = false;
        _isRefreshing = false;
      });
    }
  }

  String _formatDateTime(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('MMM dd, yyyy · hh:mm a').format(date);
    } catch (e) {
      return dateString;
    }
  }

  String _formatLocation(double? lat, double? lng) {
    if (lat == null || lng == null) return 'Unknown location';
    return '${lat.toStringAsFixed(4)}, ${lng.toStringAsFixed(4)}';
  }

  Widget _buildAlertTypeIcon(String? type) {
    Color iconColor;
    IconData icon;
    
    switch (type?.toLowerCase()) {
      case 'accident':
        iconColor = Colors.red;
        icon = Iconsax.car;
        break;
      case 'medical':
        iconColor = Colors.blue;
        icon = Iconsax.health;
        break;
      case 'fire':
        iconColor = Colors.orange;
        icon = Iconsax.like;
        break;
      default:
        iconColor = Colors.red;
        icon = Iconsax.warning_2;
    }
    
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: iconColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: iconColor, size: 24),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF4F46E5).withOpacity(0.05),
              Color(0xFF7E69AB).withOpacity(0.02),
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF4F46E5)),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Emergency Alerts",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "Live emergency reports from your area",
                            style: TextStyle(
                              color: Color(0xFF6B7280),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        "${alerts.length} alerts",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF4F46E5),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Filters
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                color: Colors.white,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip("All Alerts", true),
                      SizedBox(width: 8),
                      _buildFilterChip("Active", false),
                      SizedBox(width: 8),
                      _buildFilterChip("Medical", false),
                      SizedBox(width: 8),
                      _buildFilterChip("Accident", false),
                      SizedBox(width: 8),
                      _buildFilterChip("Other", false),
                    ],
                  ),
                ),
              ),

              // Alerts List
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _fetchAlerts,
                  color: Color(0xFF4F46E5),
                  child: isLoading
                      ? _buildLoadingState()
                      : alerts.isEmpty
                          ? _buildEmptyState()
                          : ListView.builder(
                              padding: EdgeInsets.all(20),
                              itemCount: alerts.length,
                              itemBuilder: (context, index) {
                                final alert = alerts[index];
                                final isNew = index == 0; // Example logic for new alerts
                                
                                return Container(
                                  margin: EdgeInsets.only(bottom: 16),
                                  child: _buildAlertCard(alert, isNew),
                                );
                              },
                            ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isActive) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? Color(0xFF4F46E5) : Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isActive ? Color(0xFF4F46E5) : Color(0xFFE5E7EB),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isActive ? Colors.white : Color(0xFF6B7280),
          fontWeight: FontWeight.w500,
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _buildAlertCard(Map<String, dynamic> alert, bool isNew) {
    final title = alert['alert_title'] ?? 'Emergency Alert';
    final description = alert['description'] ?? 'No description provided';
    final timestamp = alert['created_at'] ?? DateTime.now().toString();
    final locationLat = alert['latitude'];
    final locationLng = alert['longitude'];
    final alertType = alert['alert_type'] ?? 'general';

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey[200]!),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with status and time
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    if (isNew)
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          "NEW",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    SizedBox(width: isNew ? 8 : 0),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 6),
                          Text(
                            "ACTIVE",
                            style: TextStyle(
                              color: Colors.green,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Text(
                  _formatDateTime(timestamp),
                  style: TextStyle(
                    color: Color(0xFF6B7280),
                    fontSize: 12,
                  ),
                ),
              ],
            ),

            SizedBox(height: 12),

            // Alert content
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildAlertTypeIcon(alertType),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        description,
                        style: TextStyle(
                          color: Color(0xFF4B5563),
                          fontSize: 14,
                          height: 1.4,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 12),

                      // Location
                      if (locationLat != null && locationLng != null)
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: Color(0xFFF3F4F6),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Icon(Iconsax.location, size: 16, color: Color(0xFF6B7280)),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  _formatLocation(
                                    double.tryParse(locationLat.toString()),
                                    double.tryParse(locationLng.toString()),
                                  ),
                                  style: TextStyle(
                                    color: Color(0xFF6B7280),
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                      SizedBox(height: 12),

                      // Action buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                // Navigate to map view
                              },
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Color(0xFF4F46E5),
                                side: BorderSide(color: Color(0xFF4F46E5)),
                                padding: EdgeInsets.symmetric(vertical: 10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Iconsax.map, size: 16),
                                  SizedBox(width: 6),
                                  Text("View on Map"),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                // Accept/respond to alert
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF4F46E5),
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(vertical: 10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Iconsax.check, size: 16),
                                  SizedBox(width: 6),
                                  Text("Respond"),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return ListView.builder(
      padding: EdgeInsets.all(20),
      itemCount: 3,
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.only(bottom: 16),
          child: Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: Colors.grey[200]!),
            ),
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: double.infinity,
                              height: 16,
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            SizedBox(height: 8),
                            Container(
                              width: double.infinity,
                              height: 12,
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return SingleChildScrollView(
      physics: AlwaysScrollableScrollPhysics(),
      child: Container(
        height: MediaQuery.of(context).size.height * 0.7,
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Color(0xFFF3F4F6),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Iconsax.shield_tick,
                size: 50,
                color: Color(0xFF9CA3AF),
              ),
            ),
            SizedBox(height: 24),
            Text(
              "No Active Alerts",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            SizedBox(height: 12),
            Text(
              "There are currently no emergency alerts in your area. This is good news!",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF6B7280),
                fontSize: 15,
              ),
            ),
            SizedBox(height: 32),
            ElevatedButton(
              onPressed: _fetchAlerts,
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF4F46E5),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Iconsax.refresh, size: 20),
                  SizedBox(width: 8),
                  Text("Refresh Alerts"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}