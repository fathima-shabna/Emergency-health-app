// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:vitasafe/login_api.dart';
// import 'package:vitasafe/reg_api.dart';

// class VolunteerNotificationsPage extends StatefulWidget {
//   final double currentLat;
//   final double currentLng;

//   const VolunteerNotificationsPage({
//     super.key,
//     required this.currentLat,
//     required this.currentLng,
//   });

//   @override
//   State<VolunteerNotificationsPage> createState() =>
//       _VolunteerNotificationsPageState();
// }

// class _VolunteerNotificationsPageState
//     extends State<VolunteerNotificationsPage> {
//   List alerts = [];

//   final Distance distance = Distance();

//   Future<void> fetchAlerts() async {
//     try {
//       final response = await dio.get('$baseurl/view_alerts');
//       if (response.statusCode == 200 && response.data is List) {
//         // Filter alerts within 5 km
//         List nearby = [];
//         for (var alert in response.data) {
//           if (alert['Latitude'] != null && alert['Longitude'] != null) {
//             final km = distance(
//               LatLng(widget.currentLat, widget.currentLng),
//               LatLng(alert['Latitude'], alert['Longitude']),
//             ) / 1000.0; // meters to km
//             if (km <= 5) {
//               nearby.add(alert);
//             }
//           }
//         }

//         setState(() {
//           alerts = nearby;
//         });
//       } else {
//         debugPrint("Failed to fetch alerts");
//       }
//     } catch (e) {
//       debugPrint("Alert fetch error: $e");
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     fetchAlerts();
//   }

//   String formatTime(String dateString) {
//     DateTime date = DateTime.parse(dateString);
//     Duration diff = DateTime.now().difference(date);
//     if (diff.inMinutes < 60) return "${diff.inMinutes} min ago";
//     if (diff.inHours < 24) return "${diff.inHours} hours ago";
//     return "${diff.inDays} days ago";
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Nearby Notifications"),
//         backgroundColor: Colors.redAccent,
//       ),
//       body: alerts.isEmpty
//           ? const Center(child: CircularProgressIndicator())
//           : ListView.builder(
//               padding: const EdgeInsets.all(12),
//               itemCount: alerts.length,
//               itemBuilder: (context, index) {
//                 final alert = alerts[index];
//                 return Column(
//                   children: [
//                     NotificationTile(
//                       title: alert['Alert'] ?? "No Title",
//                       message: alert['Alert'] ?? "No details",
//                       time: formatTime(alert['Date']),
//                       icon: Icons.warning,
//                     ),
//                     // Map showing location
//                     if (alert['Latitude'] != null && alert['Longitude'] != null)
//                       SizedBox(
//                         height: 200,
//                         child: FlutterMap(
//                           options: MapOptions(
//                             initialCenter: LatLng(alert['Latitude'], alert['Longitude']),
//                             initialZoom: 15,
//                           ),
//                           children: [
//                             TileLayer(
//                               urlTemplate:
//                                   "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
//                               userAgentPackageName: 'com.example.vitasafe',
//                             ),
//                             MarkerLayer(
//                 markers: [
//                       Marker(
//                         width: 80,
//                         height: 80,
//                         point: LatLng(alert['Latitude'], alert['Longitude']),
//                         child: const Icon(Icons.location_on, color: Colors.red, size: 40),
//                       ),
//                 ],
//               ),
//                           ],
//                         ),
//                       ),
//                   ],
//                 );
//               },
//             ),
//     );
//   }
// }

// class NotificationTile extends StatelessWidget {
//   final String title;
//   final String message;
//   final String time;
//   final IconData icon;

//   const NotificationTile({
//     super.key,
//     required this.title,
//     required this.message,
//     required this.time,
//     required this.icon,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 3,
//       margin: const EdgeInsets.only(bottom: 12),
//       child: ListTile(
//         leading: CircleAvatar(
//           radius: 25,
//           backgroundColor: Colors.redAccent.shade100,
//           child: Icon(icon, color: Colors.white),
//         ),
//         title: Text(
//           title,
//           style: const TextStyle(fontWeight: FontWeight.bold),
//         ),
//         subtitle: Text(message),
//         trailing: Text(
//           time,
//           style: const TextStyle(fontSize: 12, color: Colors.grey),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:vitasafe/reg_api.dart';

// class VolunteerNotificationsPage extends StatefulWidget {
//   final double currentLat;
//   final double currentLng;

//   const VolunteerNotificationsPage({
//     super.key,
//     required this.currentLat,
//     required this.currentLng,
//   });

//   @override
//   State<VolunteerNotificationsPage> createState() =>
//       _VolunteerNotificationsPageState();
// }

// class _VolunteerNotificationsPageState
//     extends State<VolunteerNotificationsPage> {
//   List alerts = [];
//   List<bool> showMap = []; // Track which alerts have map visible

//   final Distance distance = Distance();

//   Future<void> fetchAlerts() async {
//     try {
//       final response = await dio.get('$baseurl/view_alerts');
//       if (response.statusCode == 200 && response.data is List) {
//         List nearby = [];
//         for (var alert in response.data) {
//           if (alert['Latitude'] != null && alert['Longitude'] != null) {
//             final km = distance(
//               LatLng(widget.currentLat, widget.currentLng),
//               LatLng(alert['Latitude'], alert['Longitude']),
//             ) / 1000.0; // meters to km
//             if (km <= 5) {
//               nearby.add(alert);
//             }
//           }
//         }
//         setState(() {
//           alerts = nearby;
//           showMap = List.generate(nearby.length, (index) => false);
//         });
//       }
//     } catch (e) {
//       debugPrint("Alert fetch error: $e");
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     fetchAlerts();
//   }

//   String formatTime(String dateString) {
//     DateTime date = DateTime.parse(dateString);
//     Duration diff = DateTime.now().difference(date);
//     if (diff.inMinutes < 60) return "${diff.inMinutes} min ago";
//     if (diff.inHours < 24) return "${diff.inHours} hours ago";
//     return "${diff.inDays} days ago";
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Nearby Notifications"),
//         backgroundColor: Colors.redAccent,
//       ),
//       body: alerts.isEmpty
//           ? const Center(child: CircularProgressIndicator())
//           : ListView.builder(
//               padding: const EdgeInsets.all(12),
//               itemCount: alerts.length,
//               itemBuilder: (context, index) {
//                 final alert = alerts[index];
//                 return Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     NotificationTile(
//                       title: alert['Alert'] ?? "No Title",
//                       message: alert['Alert'] ?? "No details",
//                       time: formatTime(alert['Date']),
//                       icon: Icons.warning,
//                     ),
//                     if (alert['Latitude'] != null &&
//                         alert['Longitude'] != null)
//                       TextButton.icon(
//                         onPressed: () {
//                           setState(() {
//                             showMap[index] = !showMap[index];
//                           });
//                         },
//                         icon: const Icon(Icons.map),
//                         label: Text(showMap[index]
//                             ? "Hide Map"
//                             : "View on Map"),
//                       ),
//                     if (showMap[index])
//                       SizedBox(
//                         height: 200,
//                         child: FlutterMap(
//                           options: MapOptions(
//                             initialCenter:
//                                 LatLng(alert['Latitude'], alert['Longitude']),
//                             initialZoom: 15,
//                           ),
//                           children: [
//                             TileLayer(
//                               urlTemplate:
//                                   "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
//                               userAgentPackageName: 'com.example.vitasafe',
//                             ),
//                             MarkerLayer(
//                               markers: [
//                                 Marker(
//                         width: 80,
//                         height: 80,
//                         point: LatLng(alert['Latitude'], alert['Longitude']),
//                         child: const Icon(Icons.location_on, color: Colors.red, size: 40),
//                       ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     const SizedBox(height: 12),
//                   ],
//                 );
//               },
//             ),
//     );
//   }
// }

// class NotificationTile extends StatelessWidget {
//   final String title;
//   final String message;
//   final String time;
//   final IconData icon;

//   const NotificationTile({
//     super.key,
//     required this.title,
//     required this.message,
//     required this.time,
//     required this.icon,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 3,
//       margin: const EdgeInsets.only(bottom: 8),
//       child: ListTile(
//         leading: CircleAvatar(
//           radius: 25,
//           backgroundColor: Colors.redAccent.shade100,
//           child: Icon(icon, color: Colors.white),
//         ),
//         title: Text(
//           title,
//           style: const TextStyle(fontWeight: FontWeight.bold),
//         ),
//         subtitle: Text(message),
//         trailing: Text(
//           time,
//           style: const TextStyle(fontSize: 12, color: Colors.grey),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:vitasafe/reg_api.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:intl/intl.dart';

class VolunteerNotificationsPage extends StatefulWidget {
  final double currentLat;
  final double currentLng;

  const VolunteerNotificationsPage({
    super.key,
    required this.currentLat,
    required this.currentLng,
  });

  @override
  State<VolunteerNotificationsPage> createState() =>
      _VolunteerNotificationsPageState();
}

class _VolunteerNotificationsPageState
    extends State<VolunteerNotificationsPage> {
  List alerts = [];
  List<bool> expandedCards = [];
  bool isLoading = true;
  bool _isRefreshing = false;
  String _filterType = 'All';
  final Distance distance = Distance();

  @override
  void initState() {
    super.initState();
    fetchAlerts();
  }

  Future<void> fetchAlerts() async {
    try {
      setState(() => _isRefreshing = true);
      final response = await dio.get('$baseurl/view_alerts');
      
      if (response.statusCode == 200 && response.data is List) {
        List nearby = [];
        for (var alert in response.data) {
          if (alert['Latitude'] != null && alert['Longitude'] != null) {
            final km = distance(
              LatLng(widget.currentLat, widget.currentLng),
              LatLng(alert['Latitude'], alert['Longitude']),
            ) / 1000.0;
            
            if (km <= 5) {
              alert['distance'] = km;
              alert['formattedTime'] = _formatTime(alert['Date']);
              alert['formattedDate'] = _formatDate(alert['Date']);
              nearby.add(alert);
            }
          }
        }
        
        // Sort by date (newest first)
        nearby.sort((a, b) {
          final dateA = DateTime.tryParse(a['Date'] ?? '');
          final dateB = DateTime.tryParse(b['Date'] ?? '');
          if (dateA == null || dateB == null) return 0;
          return dateB.compareTo(dateA);
        });
        
        setState(() {
          alerts = nearby;
          expandedCards = List.generate(nearby.length, (index) => false);
          isLoading = false;
          _isRefreshing = false;
        });
      }
    } catch (e) {
      debugPrint("Alert fetch error: $e");
      setState(() {
        isLoading = false;
        _isRefreshing = false;
      });
      _showErrorSnackBar('Failed to load alerts');
    }
  }

  String _formatTime(String dateString) {
    try {
      DateTime date = DateTime.parse(dateString);
      return DateFormat('hh:mm a').format(date);
    } catch (e) {
      return 'Time unknown';
    }
  }

  String _formatDate(String dateString) {
    try {
      DateTime date = DateTime.parse(dateString);
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final yesterday = DateTime(now.year, now.month, now.day - 1);
      final alertDate = DateTime(date.year, date.month, date.day);
      
      if (alertDate == today) return 'Today';
      if (alertDate == yesterday) return 'Yesterday';
      return DateFormat('MMM dd, yyyy').format(date);
    } catch (e) {
      return 'Date unknown';
    }
  }

  String _getTimeAgo(String dateString) {
    try {
      DateTime date = DateTime.parse(dateString);
      Duration diff = DateTime.now().difference(date);
      
      if (diff.inMinutes < 1) return 'Just now';
      if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
      if (diff.inHours < 24) return '${diff.inHours} hours ago';
      return '${diff.inDays} days ago';
    } catch (e) {
      return 'Recently';
    }
  }

  IconData _getAlertIcon(String alertType) {
    final type = (alertType ?? '').toLowerCase();
    if (type.contains('medical') || type.contains('emergency')) {
      return Icons.local_hospital;
    } else if (type.contains('accident') || type.contains('crash')) {
      return Icons.car_crash;
    } else if (type.contains('fire')) {
      return Icons.fire_truck;
    } else if (type.contains('flood') || type.contains('natural')) {
      return Icons.water_damage;
    } else {
      return Icons.warning;
    }
  }

  Color _getAlertColor(String alertType) {
    final type = (alertType ?? '').toLowerCase();
    if (type.contains('medical') || type.contains('emergency')) {
      return Colors.red;
    } else if (type.contains('accident')) {
      return Colors.orange;
    } else if (type.contains('fire')) {
      return Colors.deepOrange;
    } else if (type.contains('flood') || type.contains('natural')) {
      return Colors.blue;
    } else {
      return Colors.amber;
    }
  }

  Widget _buildAlertCard(Map<String, dynamic> alert, int index) {
    final distance = alert['distance']?.toStringAsFixed(1) ?? '0.0';
    final alertType = alert['Alert'] ?? 'Emergency Alert';
    final alertMessage = alert['Alert_Message'] ?? alert['Alert'] ?? 'No details provided';
    
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _getAlertColor(alertType).withOpacity(0.2),
            width: 1.5,
          ),
        ),
        child: Column(
          children: [
            // Alert Header
            GestureDetector(
              onTap: () {
                setState(() {
                  expandedCards[index] = !expandedCards[index];
                });
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _getAlertColor(alertType).withOpacity(0.05),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: _getAlertColor(alertType),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _getAlertIcon(alertType),
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            alertType,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(
                                Icons.access_time,
                                size: 12,
                                color: Colors.grey[600],
                              ),
                              const SizedBox(width: 4),
                              Text(
                                alert['formattedDate'] ?? 'Today',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '• ${alert['formattedTime'] ?? 'Now'}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getAlertColor(alertType).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.location_on,
                                size: 12,
                                color: _getAlertColor(alertType),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '$distance km',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: _getAlertColor(alertType),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _getTimeAgo(alert['Date']),
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            // Alert Details
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              child: Container(
                constraints: expandedCards[index]
                    ? const BoxConstraints()
                    : const BoxConstraints(maxHeight: 0),
                child: Column(
                  children: [
                    // Message
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.description,
                            size: 16,
                            color: Colors.grey[600],
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              alertMessage,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[800],
                                height: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Location Details
                    if (alert['Address'] != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.place,
                              size: 16,
                              color: Colors.grey[600],
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                alert['Address'],
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey[700],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    
                    // Map View
                    if (alert['Latitude'] != null && alert['Longitude'] != null)
                      Container(
                        margin: const EdgeInsets.all(16),
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey[300]!),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Stack(
                            children: [
                              FlutterMap(
                                options: MapOptions(
                                  initialCenter: LatLng(
                                    alert['Latitude'],
                                    alert['Longitude'],
                                  ),
                                  initialZoom: 15,
                                  // interactiveFlags: InteractiveFlag.pinchZoom |
                                  //     InteractiveFlag.drag,
                                ),
                                children: [
                                  TileLayer(
                                    urlTemplate:
                                        "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                                    userAgentPackageName: 'com.example.vitasafe',
                                  ),
                                  MarkerLayer(
                                    markers: [
                                      Marker(
                                        width: 40,
                                        height: 40,
                                        point: LatLng(
                                          alert['Latitude'],
                                          alert['Longitude'],
                                        ),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: Colors.red,
                                            shape: BoxShape.circle,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.red.withOpacity(0.5),
                                                blurRadius: 8,
                                                spreadRadius: 2,
                                              ),
                                            ],
                                          ),
                                          child: const Icon(
                                            Icons.location_on,
                                            color: Colors.white,
                                            size: 24,
                                          ),
                                        ),
                                      ),
                                      // Current location marker
                                      Marker(
                                        width: 40,
                                        height: 40,
                                        point: LatLng(
                                          widget.currentLat,
                                          widget.currentLng,
                                        ),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: Colors.blue,
                                            shape: BoxShape.circle,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.blue.withOpacity(0.5),
                                                blurRadius: 8,
                                                spreadRadius: 2,
                                              ),
                                            ],
                                          ),
                                          child: const Icon(
                                            Icons.person_pin_circle,
                                            color: Colors.white,
                                            size: 24,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Positioned(
                                bottom: 10,
                                right: 10,
                                child: FloatingActionButton.small(
                                  onPressed: () async {
                                    final url = Uri.parse(
                                      'https://www.google.com/maps/dir/?api=1&destination=${alert['Latitude']},${alert['Longitude']}&travelmode=driving',
                                    );
                                    if (await canLaunchUrl(url)) {
                                      await launchUrl(url);
                                    }
                                  },
                                  backgroundColor: Colors.white,
                                  child: const Icon(
                                    Icons.directions,
                                    color: Colors.blue,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    
                    // Action Buttons
                    // Padding(
                    //   padding: const EdgeInsets.symmetric(
                    //     horizontal: 16,
                    //     vertical: 12,
                    //   ),
                    //   child: Row(
                    //     children: [
                    //       Expanded(
                    //         child: OutlinedButton.icon(
                    //           onPressed: () {
                    //             // Accept alert action
                    //             _showAcceptDialog(alert);
                    //           },
                    //           icon: const Icon(Icons.check_circle, size: 18),
                    //           label: const Text('Accept Alert'),
                    //           style: OutlinedButton.styleFrom(
                    //             padding: const EdgeInsets.symmetric(vertical: 12),
                    //             shape: RoundedRectangleBorder(
                    //               borderRadius: BorderRadius.circular(12),
                    //             ),
                    //             side: const BorderSide(color: Colors.green),
                    //           ),
                    //         ),
                    //       ),
                    //       const SizedBox(width: 12),
                    //       Expanded(
                    //         child: ElevatedButton.icon(
                    //           onPressed: () {
                    //             // Navigate to alert action
                    //             _showNavigateDialog(alert);
                    //           },
                    //           icon: const Icon(Icons.navigation, size: 18),
                    //           label: const Text('Navigate'),
                    //           style: ElevatedButton.styleFrom(
                    //             backgroundColor: Colors.red,
                    //             foregroundColor: Colors.white,
                    //             padding: const EdgeInsets.symmetric(vertical: 12),
                    //             shape: RoundedRectangleBorder(
                    //               borderRadius: BorderRadius.circular(12),
                    //             ),
                    //           ),
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAcceptDialog(Map<String, dynamic> alert) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Accept Alert'),
        content: const Text('Are you sure you want to accept this emergency alert and respond?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSnackBar('Alert accepted. You will be assigned to respond.');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
            ),
            child: const Text('Accept'),
          ),
        ],
      ),
    );
  }

  void _showNavigateDialog(Map<String, dynamic> alert) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Navigation'),
        content: const Text('This will open Google Maps with directions to the alert location.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              final url = Uri.parse(
                'https://www.google.com/maps/dir/?api=1&destination=${alert['Latitude']},${alert['Longitude']}&travelmode=driving',
              );
              if (await canLaunchUrl(url)) {
                await launchUrl(url);
              } else {
                _showErrorSnackBar('Could not launch maps');
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
            ),
            child: const Text('Open Maps'),
          ),
        ],
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.teal,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Emergency Alerts',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.red,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: fetchAlerts,
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: Column(
        children: [
          // Header Info
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      color: Colors.red,
                      size: 18,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Within 5 km radius',
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${alerts.length} alerts',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.red,
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Alerts List
          Expanded(
            child: isLoading
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(color: Colors.red),
                        SizedBox(height: 16),
                        Text(
                          'Loading emergency alerts...',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : alerts.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.notifications_off,
                              size: 80,
                              color: Colors.grey[300],
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'No active alerts nearby',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Alerts within 5 km will appear here',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[500],
                              ),
                            ),
                            const SizedBox(height: 20),
                            ElevatedButton.icon(
                              onPressed: fetchAlerts,
                              icon: const Icon(Icons.refresh),
                              label: const Text('Refresh'),
                            ),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: fetchAlerts,
                        color: Colors.red,
                        child: ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: alerts.length,
                          itemBuilder: (context, index) {
                            return _buildAlertCard(alerts[index], index);
                          },
                        ),
                      ),
          ),
          
          // Emergency Info
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.05),
              border: Border(
                top: BorderSide(color: Colors.red.withOpacity(0.2)),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.info_outline,
                    color: Colors.red,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Volunteer Response',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                          color: Colors.red,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Accept alerts you can respond to. Only proceed if you are trained and equipped.',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.red[800],
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}