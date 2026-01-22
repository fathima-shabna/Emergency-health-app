
// import 'dart:async';
// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:vitasafe/blood_donation.dart';
// import 'package:vitasafe/login.dart';
// import 'package:vitasafe/login_api.dart';
// import 'package:vitasafe/volunteer.dart';
// import 'package:vitasafe/volunteer_feedback&ratings.dart';
// import 'package:vitasafe/volunteer_notifications.dart';
// import 'package:vitasafe/volunteer_taskassignment.dart';
// import 'package:vitasafe/volunteeracceptedbloodhistory.dart';
// import 'package:vitasafe/reg_api.dart'; // contains baseurl

// class VolunteerModulePage extends StatefulWidget {
//   const VolunteerModulePage({super.key});

//   @override
//   State<VolunteerModulePage> createState() => _VolunteerModulePageState();
// }

// class _VolunteerModulePageState extends State<VolunteerModulePage> {
//   final Dio dio = Dio();
//   Timer? _timer;
//   int? _lastAlertId;
//   double? volunteerLat;
//   double? volunteerLon;

//   @override
//   void initState() {
//     super.initState();
//     _fetchVolunteerLocation().then((_) => _fetchLatestAlert());
//     _timer = Timer.periodic(const Duration(minutes: 10), (_) => _fetchLatestAlert());
//   }

//   @override
//   void dispose() {
//     _timer?.cancel();
//     super.dispose();
//   }

//   Future<void> _fetchVolunteerLocation() async {
//     try {
//       Position position = await Geolocator.getCurrentPosition(
//           desiredAccuracy: LocationAccuracy.high);
//       setState(() {
//         volunteerLat = position.latitude;
//       volunteerLon = position.longitude;
//       });
//     } catch (e) {
//       debugPrint("Error getting location: $e");
//     }
//   }

//   double calculateDistance(lat1, lon1, lat2, lon2) {
//     const R = 6371; // km
//     final dLat = _deg2rad(lat2 - lat1);
//     final dLon = _deg2rad(lon2 - lon1);
//     final a = pow(sin(dLat / 2), 2) +
//         cos(_deg2rad(lat1)) * cos(_deg2rad(lat2)) * pow(sin(dLon / 2), 2);
//     final c = 2 * atan2(sqrt(a), sqrt(1 - a));
//     return R * c;
//   }

//   double _deg2rad(deg) => deg * (pi / 180);

//   double? _parseDouble(dynamic value) {
//     if (value == null) return null;
//     if (value is double) return value;
//     if (value is int) return value.toDouble();
//     if (value is String) return double.tryParse(value);
//     return double.tryParse(value.toString());
//   }

//   Future<void> _fetchLatestAlert() async {
//     if (volunteerLat == null || volunteerLon == null) return;

//     try {
//       final response = await dio.get("$baseurl/alert");
//       if (response.statusCode == 200 && response.data['id'] != null) {
//         final alertData = response.data;

//         final alertLat = _parseDouble(alertData['Latitude']);
//         final alertLon = _parseDouble(alertData['Longitude']);

//         if (alertLat != null && alertLon != null) {
//           final distance = calculateDistance(volunteerLat, volunteerLon, alertLat, alertLon);

//           if (distance <= 5 && _lastAlertId != alertData['id']) {
//             _lastAlertId = alertData['id'];
//             // _showAlertDialog(alertData, alertLat, alertLon);
//           }
//         }
//       }
//     } catch (e) {
//       debugPrint("Error fetching alert: $e");
//     }
//   }

//   // void _showAlertDialog(Map<String, dynamic> alertData, double alertLat, double alertLon) {
//   //   showDialog(
//   //     context: context,
//   //     builder: (context) => AlertDialog(
//   //       title: const Text("New Nearby Accident Alert!"),
//   //       content: Column(
//   //         mainAxisSize: MainAxisSize.min,
//   //         children: [
//   //           Text("Alert: ${alertData['Alert']}"),
//   //           Text("Distance: ${calculateDistance(volunteerLat!, volunteerLon!, alertLat, alertLon).toStringAsFixed(2)} km"),
//   //         ],
//   //       ),
//   //       actions: [
//   //         TextButton(
//   //           onPressed: () {
//   //             Navigator.pop(context);
//   //             _showMap(alertLat, alertLon);
//   //           },
//   //           child: const Text("View on Map"),
//   //         ),
//   //         TextButton(
//   //           onPressed: () => Navigator.pop(context),
//   //           child: const Text("Dismiss"),
//   //         ),
//   //       ],
//   //     ),
//   //   );
//   // }

//   void _showMap(double lat, double lon) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => Scaffold(
//           appBar: AppBar(title: const Text("Alert Location"), backgroundColor: Colors.redAccent),
//           body: FlutterMap(
//             options: MapOptions(
//               initialCenter: LatLng(lat, lon),
//               initialZoom: 15,
//             ),
//             children: [
//               TileLayer(
//                 urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
//               ),
//               MarkerLayer(
//                 markers: [
//                       Marker(
//                         width: 80,
//                         height: 80,
//                         point: LatLng(lat, lon),
//                         child: const Icon(Icons.location_on, color: Colors.red, size: 40),
//                       ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (volunteerLat == null || volunteerLon == null) {
//     return const Scaffold(
//       body: Center(
//         child: CircularProgressIndicator(),
//       ),
//     );
//   }
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Volunteer Module"),
//         backgroundColor: Colors.red,
//         actions: [
//           IconButton(
//             onPressed: () {
//               Navigator.pushAndRemoveUntil(
//                 context,
//                 MaterialPageRoute(builder: (context) => LoginScreen()),
//                 (route) => false,
//               );
//             },
//             icon: const Icon(Icons.logout),
//           ),
//         ],
//       ),
//       body: GridView.count(
//         crossAxisCount: 2,
//         padding: const EdgeInsets.all(16),
//         crossAxisSpacing: 12,
//         mainAxisSpacing: 12,
//         children: [
//           _buildCard(
//             context,
//             title: "Profile Management",
//             icon: Icons.person,
//             page: VolunteerProfilePage(),
//           ),
//           _buildCard(
//             context,
//             title: "Task Assignment",
//             icon: Icons.assignment,
//             page: VolunteerTaskAssignmentPage(),
//           ),
//           _buildCard(
//             context,
//             title: "Notifications & Alerts",
//             icon: Icons.notifications_active,
//             page: VolunteerNotificationsPage(currentLat: volunteerLat!, currentLng: volunteerLon!,),
//           ),
//           _buildCard(
//             context,
//             title: "Blood Donation Volunteering",
//             icon: Icons.bloodtype,
//             page: BloodDonationVolunteerPage(volunteerId: lid!),
//           ),
//           _buildCard(
//             context,
//             title: "Blood Donation History",
//             icon: Icons.bloodtype,
//             page: BloodDonationHistoryPage(volunteerId: lid!),
//           ),
//           _buildCard(
//             context,
//             title: "Feedback & Ratings",
//             icon: Icons.star_rate,
//             page: VolunteerFeedbackPage(),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildCard(BuildContext context, {required String title, required IconData icon, required Widget page}) {
//     return GestureDetector(
//       onTap: () => Navigator.push(
//         context,
//         MaterialPageRoute(builder: (context) => page),
//       ),
//       child: Container(
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.grey.shade300,
//               blurRadius: 6,
//               offset: const Offset(2, 2),
//             ),
//           ],
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, size: 40, color: Colors.redAccent),
//             const SizedBox(height: 10),
//             Text(
//               title,
//               textAlign: TextAlign.center,
//               style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:geolocator/geolocator.dart';
import 'package:vitasafe/blood_donation.dart';
import 'package:vitasafe/login.dart';
import 'package:vitasafe/login_api.dart';
import 'package:vitasafe/volunteer.dart';
import 'package:vitasafe/volunteer_feedback&ratings.dart';
import 'package:vitasafe/volunteer_notifications.dart';
import 'package:vitasafe/volunteer_taskassignment.dart';
import 'package:vitasafe/volunteeracceptedbloodhistory.dart';
import 'package:vitasafe/reg_api.dart';

class VolunteerModulePage extends StatefulWidget {
  const VolunteerModulePage({super.key});

  @override
  State<VolunteerModulePage> createState() => _VolunteerModulePageState();
}

class _VolunteerModulePageState extends State<VolunteerModulePage> {
  final Dio dio = Dio();
  Timer? _timer;
  int? _lastAlertId;
  double? volunteerLat;
  double? volunteerLon;
  int _activeAlerts = 0;
  int _completedTasks = 0;
  int _pendingTasks = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeVolunteerData();
  }

  Future<void> _initializeVolunteerData() async {
    try {
      await _fetchVolunteerLocation();
      await _fetchVolunteerStats();
      await _fetchLatestAlert();
      
      // Start periodic updates
      _timer = Timer.periodic(const Duration(minutes: 10), (_) {
        _fetchLatestAlert();
        _fetchVolunteerStats();
      });
    } catch (e) {
      debugPrint("Error initializing volunteer data: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _fetchVolunteerLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium,
      );
      setState(() {
        volunteerLat = position.latitude;
        volunteerLon = position.longitude;
      });
    } catch (e) {
      debugPrint("Error getting location: $e");
    }
  }

  Future<void> _fetchVolunteerStats() async {
    try {
      // Fetch volunteer statistics
      // You can replace these with actual API calls
      setState(() {
        _activeAlerts = 3; // Example data
        _completedTasks = 12; // Example data
        _pendingTasks = 5; // Example data
      });
    } catch (e) {
      debugPrint("Error fetching stats: $e");
    }
  }

  Future<void> _fetchLatestAlert() async {
    if (volunteerLat == null || volunteerLon == null) return;

    try {
      final response = await dio.get("$baseurl/alert");
      if (response.statusCode == 200 && response.data['id'] != null) {
        final alertData = response.data;

        final alertLat = _parseDouble(alertData['Latitude']);
        final alertLon = _parseDouble(alertData['Longitude']);

        if (alertLat != null && alertLon != null) {
          final distance = calculateDistance(
            volunteerLat!, volunteerLon!, alertLat, alertLon);

          if (distance <= 5 && _lastAlertId != alertData['id']) {
            _lastAlertId = alertData['id'];
            // You can show alert dialog here if needed
          }
        }
      }
    } catch (e) {
      debugPrint("Error fetching alert: $e");
    }
  }

  double calculateDistance(lat1, lon1, lat2, lon2) {
    const R = 6371;
    final dLat = _deg2rad(lat2 - lat1);
    final dLon = _deg2rad(lon2 - lon1);
    final a = pow(sin(dLat / 2), 2) +
        cos(_deg2rad(lat1)) * cos(_deg2rad(lat2)) * pow(sin(dLon / 2), 2);
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return R * c;
  }

  double _deg2rad(deg) => deg * (pi / 180);

  double? _parseDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return double.tryParse(value.toString());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Widget _buildFeatureCard({
    required String title,
    required IconData icon,
    required Color color,
    required Widget page,
    required String subtitle,
  }) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        ),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withOpacity(0.1),
                Colors.white,
              ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: color, size: 24),
                  ),
                  Icon(Icons.arrow_forward_ios, size: 16, color: color),
                ],
              ),
              const SizedBox(height: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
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
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required int count,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 18, color: color),
              ),
              const Spacer(),
              Text(
                count.toString(),
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: Colors.grey[50],
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(color: Colors.teal),
              const SizedBox(height: 16),
              Text(
                'Loading volunteer dashboard...',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Volunteer Dashboard',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
                (route) => false,
              );
            },
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.logout, size: 20),
            ),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Welcome Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.teal,
                    Colors.teal.shade700,
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.volunteer_activism,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Welcome Volunteer!',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              volunteerLat != null && volunteerLon != null
                                  ? 'Location: Ready for emergencies'
                                  : 'Enable location for better service',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white.withOpacity(0.9),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  
                  // Stats Overview
                  Row(
                    children: [
                      Expanded(
                        child: _buildStatCard(
                          title: 'Active Alerts',
                          count: _activeAlerts,
                          icon: Icons.warning,
                          color: Colors.orange,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildStatCard(
                          title: 'Completed',
                          count: _completedTasks,
                          icon: Icons.check_circle,
                          color: Colors.green,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildStatCard(
                          title: 'Pending',
                          count: _pendingTasks,
                          icon: Icons.pending,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Quick Actions
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Quick Actions',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Tap on any service to get started',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
            
            // Main Features Grid
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.9,
                children: [
                  _buildFeatureCard(
                    title: 'Task Assignment',
                    icon: Icons.assignment_turned_in,
                    color: Colors.blue,
                    page: VolunteerTaskAssignmentPage(),
                    subtitle: 'View assigned tasks',
                  ),
                  _buildFeatureCard(
                    title: 'Alerts & Notifications',
                    icon: Icons.notifications_active,
                    color: Colors.orange,
                    page: VolunteerNotificationsPage(
                      currentLat: volunteerLat ?? 0.0,
                      currentLng: volunteerLon ?? 0.0,
                    ),
                    subtitle: 'Emergency alerts nearby',
                  ),
                  _buildFeatureCard(
                    title: 'Blood Donation',
                    icon: Icons.bloodtype,
                    color: Colors.red,
                    page: BloodDonationVolunteerPage(volunteerId: lid!),
                    subtitle: 'Donation volunteering',
                  ),
                  _buildFeatureCard(
                    title: 'Donation History',
                    icon: Icons.history,
                    color: Colors.purple,
                    page: BloodDonationHistoryPage(volunteerId: lid!),
                    subtitle: 'View past donations',
                  ),
                  _buildFeatureCard(
                    title: 'Profile',
                    icon: Icons.person,
                    color: Colors.teal,
                    page: VolunteerProfilePage(),
                    subtitle: 'Manage your profile',
                  ),
                  _buildFeatureCard(
                    title: 'Feedback & Ratings',
                    icon: Icons.star_rate,
                    color: Colors.amber,
                    page: VolunteerFeedbackPage(),
                    subtitle: 'Share your experience',
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Emergency Quick Actions
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 20),
            //   child: Column(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       const Text(
            //         'Emergency Response',
            //         style: TextStyle(
            //           fontSize: 18,
            //           fontWeight: FontWeight.bold,
            //           color: Colors.black87,
            //         ),
            //       ),
            //       const SizedBox(height: 4),
            //       Text(
            //         'Quick access for urgent situations',
            //         style: TextStyle(
            //           fontSize: 14,
            //           color: Colors.grey[600],
            //         ),
            //       ),
            //       const SizedBox(height: 16),
                  
            //       Container(
            //         padding: const EdgeInsets.all(16),
            //         decoration: BoxDecoration(
            //           color: Colors.white,
            //           borderRadius: BorderRadius.circular(16),
            //           boxShadow: [
            //             BoxShadow(
            //               color: Colors.black.withOpacity(0.05),
            //               blurRadius: 8,
            //               offset: const Offset(0, 4),
            //             ),
            //           ],
            //         ),
            //         child: Row(
            //           mainAxisAlignment: MainAxisAlignment.spaceAround,
            //           children: [
            //             Column(
            //               children: [
            //                 Container(
            //                   padding: const EdgeInsets.all(16),
            //                   decoration: BoxDecoration(
            //                     color: Colors.red.withOpacity(0.1),
            //                     shape: BoxShape.circle,
            //                   ),
            //                   child: const Icon(
            //                     Icons.emergency,
            //                     color: Colors.red,
            //                     size: 28,
            //                   ),
            //                 ),
            //                 const SizedBox(height: 8),
            //                 const Text(
            //                   'Emergency\nCall',
            //                   textAlign: TextAlign.center,
            //                   style: TextStyle(
            //                     fontSize: 12,
            //                     fontWeight: FontWeight.w600,
            //                   ),
            //                 ),
            //               ],
            //             ),
            //             Column(
            //               children: [
            //                 Container(
            //                   padding: const EdgeInsets.all(16),
            //                   decoration: BoxDecoration(
            //                     color: Colors.orange.withOpacity(0.1),
            //                     shape: BoxShape.circle,
            //                   ),
            //                   child: const Icon(
            //                     Icons.location_on,
            //                     color: Colors.orange,
            //                     size: 28,
            //                   ),
            //                 ),
            //                 const SizedBox(height: 8),
            //                 const Text(
            //                   'Share\nLocation',
            //                   textAlign: TextAlign.center,
            //                   style: TextStyle(
            //                     fontSize: 12,
            //                     fontWeight: FontWeight.w600,
            //                   ),
            //                 ),
            //               ],
            //             ),
            //             Column(
            //               children: [
            //                 Container(
            //                   padding: const EdgeInsets.all(16),
            //                   decoration: BoxDecoration(
            //                     color: Colors.green.withOpacity(0.1),
            //                     shape: BoxShape.circle,
            //                   ),
            //                   child: const Icon(
            //                     Icons.local_hospital,
            //                     color: Colors.green,
            //                     size: 28,
            //                   ),
            //                 ),
            //                 const SizedBox(height: 8),
            //                 const Text(
            //                   'First Aid\nGuide',
            //                   textAlign: TextAlign.center,
            //                   style: TextStyle(
            //                     fontSize: 12,
            //                     fontWeight: FontWeight.w600,
            //                   ),
            //                 ),
            //               ],
            //             ),
            //           ],
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
            
            // const SizedBox(height: 24),
            
            // // Information Card
            // Container(
            //   margin: const EdgeInsets.all(20),
            //   padding: const EdgeInsets.all(16),
            //   decoration: BoxDecoration(
            //     color: Colors.teal.withOpacity(0.1),
            //     borderRadius: BorderRadius.circular(16),
            //     border: Border.all(color: Colors.teal.withOpacity(0.2)),
            //   ),
            //   child: Row(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       Icon(
            //         Icons.info_outline,
            //         color: Colors.teal,
            //         size: 20,
            //       ),
            //       const SizedBox(width: 12),
            //       Expanded(
            //         child: Column(
            //           crossAxisAlignment: CrossAxisAlignment.start,
            //           children: [
            //             const Text(
            //               'Volunteer Information',
            //               style: TextStyle(
            //                 fontWeight: FontWeight.w600,
            //                 color: Colors.teal,
            //               ),
            //             ),
            //             const SizedBox(height: 8),
            //             Text(
            //               'You are currently registered as an active volunteer. '
            //               'Emergency alerts within 5km will be notified automatically.',
            //               style: TextStyle(
            //                 fontSize: 13,
            //                 color: Colors.teal[800],
            //                 height: 1.4,
            //               ),
            //             ),
            //           ],
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
            
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}