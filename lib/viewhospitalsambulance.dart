// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:vitasafe/Doctorview.dart';
// import 'package:vitasafe/reg_api.dart';
// import 'package:vitasafe/vehicleview.dart';

// class NearbyhospitalAmbulance extends StatefulWidget {
//   const NearbyhospitalAmbulance({super.key});

//   @override
//   State<NearbyhospitalAmbulance> createState() => _NearbyhospitalAmbulanceState();
// }

// class _NearbyhospitalAmbulanceState extends State<NearbyhospitalAmbulance> {
//   List<dynamic> hospitals = [];
//   bool isLoading = true;
//   late Position userPosition;

//   @override
//   void initState() {
//     super.initState();
//     _initialize();
//   }

//   Future<void> _initialize() async {
//     try {
//       await _getUserLocation();
//       await _fetchHospitals();
//     } catch (e) {
//       debugPrint('Initialization error: $e');
//       setState(() => isLoading = false);
//     }
//   }

//   /// Get current user's latitude and longitude
//   Future<void> _getUserLocation() async {
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) throw Exception("Location services are disabled.");

//     LocationPermission permission = await Geolocator.requestPermission();
//     if (permission == LocationPermission.denied ||
//         permission == LocationPermission.deniedForever) {
//       throw Exception("Location permissions are denied.");
//     }

//     userPosition = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high);
//   }

//   /// Fetch hospital list from your API (replace URL)
//   Future<void> _fetchHospitals() async {
//     try {
      

//       final response = await Dio().get('$baseurl/Hospital_view');
//       print(response.data);

//       if (response.statusCode == 200 && response.data is List) {
//         List data = response.data;

//         // Compute distance for each hospital
//         List nearbyHospitals = [];
//         for (var hospital in data) {
//           double lat = double.tryParse(hospital['latitude'].toString()) ?? 0.0;
//           double lng = double.tryParse(hospital['longitude'].toString()) ?? 0.0;

//           double distance = _calculateDistance(
//               userPosition.latitude, userPosition.longitude, lat, lng);

//           if (distance <= 5.0) {
//             // only include hospitals within 5 km
//             hospital['distance'] = distance;
//             nearbyHospitals.add(hospital);
//           }
//         }

//         // Sort by distance ascending
//         nearbyHospitals.sort((a, b) => a['distance'].compareTo(b['distance']));

//         setState(() {
//           hospitals = nearbyHospitals;
//           isLoading = false;
//         });
//       } else {
//         throw Exception("Invalid data format");
//       }
//     } catch (e) {
//       debugPrint('API error: $e');
//       setState(() => isLoading = false);
//     }
//   }

//   /// Haversine distance (in km)
//   double _calculateDistance(
//       double lat1, double lon1, double lat2, double lon2) {
//     const R = 6371; // Earth radius (km)
//     final dLat = _deg2rad(lat2 - lat1);
//     final dLon = _deg2rad(lon2 - lon1);
//     final a = sin(dLat / 2) * sin(dLat / 2) +
//         cos(_deg2rad(lat1)) * cos(_deg2rad(lat2)) *
//             sin(dLon / 2) * sin(dLon / 2);
//     final c = 2 * atan2(sqrt(a), sqrt(1 - a));
//     return R * c;
//   }

//   double _deg2rad(double deg) => deg * (pi / 180);

//   /// Launch a phone call
//   void _callHospital(String phone) async {
//     final uri = Uri.parse("tel:$phone");
//     if (await canLaunchUrl(uri)) {
//       await launchUrl(uri);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Hospitals Within 5 KM"),
//         backgroundColor: Colors.redAccent,
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : hospitals.isEmpty
//               ? const Center(
//                   child: Text(
//                     "No hospitals found within 5 km radius.",
//                     style: TextStyle(fontSize: 16),
//                   ),
//                 )
//               : ListView.builder(
//                   itemCount: hospitals.length,
//                   itemBuilder: (context, index) {
//                     final hospital = hospitals[index];
//                     return Card(
//                       margin:
//                           const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//                       elevation: 4,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: ListTile(
//   onTap: () {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => AmbulanceListPage(
//           hospitalId: hospital['id'],   // adjust field name if needed
//           hospitalName: hospital['HospitalName'] ?? 'Hospital',
//         ),
//       ),
//     );
//   },
//   title: Text(
//     hospital['HospitalName'] ?? 'Unnamed Hospital',
//     style: const TextStyle(
//       fontWeight: FontWeight.bold,
//       color: Colors.redAccent,
//     ),
//   ),
//   subtitle: Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(hospital['Email'] ?? ''),
//       Text('Phone: ${hospital['Contact_no'] ?? 'N/A'}'),
//       Text('Address: ${hospital['Address'] ?? ''}'),
//       Text(
//         'Distance: ${hospital['distance']?.toStringAsFixed(2)} km',
//         style: const TextStyle(color: Colors.grey),
//       ),
//       // TextButton(onPressed: (){},
//       // child: Text("BED-BOOK", style: TextStyle(color: Colors.black)),
//       // style: TextButton.styleFrom(backgroundColor: Colors.grey),
//       // )
//     ],
//   ),
//   trailing: IconButton(
//     icon: const Icon(Icons.call, color: Colors.green),
//     onPressed: () => _callHospital(hospital['Contact_no']),
//   ),
// )

//                     );
//                   },
//                 ),
//     );
//   }
// }

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:vitasafe/reg_api.dart';
import 'package:vitasafe/vehicleview.dart';
import 'package:intl/intl.dart';

class NearbyhospitalAmbulance extends StatefulWidget {
  const NearbyhospitalAmbulance({super.key});

  @override
  State<NearbyhospitalAmbulance> createState() => _NearbyhospitalAmbulanceState();
}

class _NearbyhospitalAmbulanceState extends State<NearbyhospitalAmbulance> {
  List<dynamic> hospitals = [];
  bool isLoading = true;
  bool _isRefreshing = false;
  late Position userPosition;
  String _searchQuery = '';
  String _sortBy = 'distance';
  Map<String, int> _hospitalAmbulanceCounts = {};

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    try {
      await _getUserLocation();
      await _fetchHospitals();
    } catch (e) {
      debugPrint('Initialization error: $e');
      setState(() => isLoading = false);
      _showErrorSnackBar('Failed to initialize. Please check your location settings.');
    }
  }

  Future<void> _getUserLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception("Location services are disabled.");
    }

    LocationPermission permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw Exception("Location permissions are denied.");
    }

    userPosition = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.medium,
    );
  }

  Future<void> _fetchHospitals() async {
    try {
      setState(() => _isRefreshing = true);
      
      final response = await Dio().get('$baseurl/Hospital_view');
      print(response.data);

      if (response.statusCode == 200 && response.data is List) {
        List data = response.data;
        List nearbyHospitals = [];

        for (var hospital in data) {
          double lat = double.tryParse(hospital['latitude'].toString()) ?? 0.0;
          double lng = double.tryParse(hospital['longitude'].toString()) ?? 0.0;

          double distance = _calculateDistance(
            userPosition.latitude,
            userPosition.longitude,
            lat,
            lng,
          );

          if (distance <= 5.0) {
            hospital['distance'] = distance;
            nearbyHospitals.add(hospital);
            
            // Try to fetch ambulance count for this hospital
            try {
              final ambulanceResponse = await Dio().get('$baseurl/ambulance_view/${hospital['id']}');
              if (ambulanceResponse.statusCode == 200 && ambulanceResponse.data is List) {
                _hospitalAmbulanceCounts[hospital['id'].toString()] = ambulanceResponse.data.length;
              }
            } catch (e) {
              debugPrint('Error fetching ambulances for hospital ${hospital['id']}: $e');
            }
          }
        }

        // Apply sorting
        nearbyHospitals.sort((a, b) {
          if (_sortBy == 'distance') {
            return a['distance'].compareTo(b['distance']);
          } else if (_sortBy == 'name') {
            return (a['HospitalName'] ?? '').compareTo(b['HospitalName'] ?? '');
          } else if (_sortBy == 'ambulances') {
            int ambulancesA = _hospitalAmbulanceCounts[a['id'].toString()] ?? 0;
            int ambulancesB = _hospitalAmbulanceCounts[b['id'].toString()] ?? 0;
            return ambulancesB.compareTo(ambulancesA); // Descending order (most ambulances first)
          }
          return 0;
        });

        setState(() {
          hospitals = nearbyHospitals;
          isLoading = false;
          _isRefreshing = false;
        });
      } else {
        throw Exception("Invalid data format");
      }
    } catch (e) {
      debugPrint('API error: $e');
      setState(() {
        isLoading = false;
        _isRefreshing = false;
      });
      _showErrorSnackBar('Failed to fetch hospitals');
    }
  }

  double _calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    const R = 6371;
    final dLat = _deg2rad(lat2 - lat1);
    final dLon = _deg2rad(lon2 - lon1);
    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_deg2rad(lat1)) * cos(_deg2rad(lat2)) *
            sin(dLon / 2) * sin(dLon / 2);
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return R * c;
  }

  double _deg2rad(double deg) => deg * (pi / 180);

  // Future<void> _callHospital(String phone) async {
  //   final uri = Uri.parse("tel:$phone");
  //   if (await canLaunchUrl(uri)) {
  //     await launchUrl(uri, mode: LaunchMode.externalApplication);
  //   } else {
  //     _showSnackBar('Could not launch phone app');
  //   }
  // }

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

  List<dynamic> get filteredHospitals {
    if (_searchQuery.isEmpty) return hospitals;
    return hospitals.where((hospital) {
      final name = hospital['HospitalName']?.toString().toLowerCase() ?? '';
      final address = hospital['Address']?.toString().toLowerCase() ?? '';
      return name.contains(_searchQuery.toLowerCase()) ||
             address.contains(_searchQuery.toLowerCase());
    }).toList();
  }

  Widget _buildHospitalCard(dynamic hospital) {
    final distance = hospital['distance']?.toStringAsFixed(1) ?? '0.0';
    final phone = hospital['Contact_no']?.toString() ?? '';
    final ambulanceCount = _hospitalAmbulanceCounts[hospital['id'].toString()] ?? 0;
    
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AmbulanceListPage(
                hospitalId: hospital['id'],
                hospitalName: hospital['HospitalName'] ?? 'Hospital',
              ),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hospital Header
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.local_hospital,
                      color: Colors.red,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          hospital['HospitalName'] ?? 'Unnamed Hospital',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),
                        // Distance Chip
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.location_on,
                                color: Colors.red,
                                size: 14,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '$distance km away',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  // IconButton(
                  //   icon: Container(
                  //     padding: const EdgeInsets.all(8),
                  //     decoration: BoxDecoration(
                  //       color: Colors.green.withOpacity(0.1),
                  //       shape: BoxShape.circle,
                  //     ),
                  //     child: const Icon(
                  //       Icons.call,
                  //       color: Colors.green,
                  //       size: 20,
                  //     ),
                  //   ),
                  //   onPressed: () => _callHospital(phone),
                  // ),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // Ambulance Availability
              // Container(
              //   padding: const EdgeInsets.all(12),
              //   decoration: BoxDecoration(
              //     color: ambulanceCount > 0 
              //         ? Colors.teal.withOpacity(0.1)
              //         : Colors.orange.withOpacity(0.1),
              //     borderRadius: BorderRadius.circular(12),
              //     border: Border.all(
              //       color: ambulanceCount > 0 
              //           ? Colors.teal.withOpacity(0.3)
              //           : Colors.orange.withOpacity(0.3),
              //     ),
              //   ),
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //     children: [
              //       Row(
              //         children: [
              //           Icon(
              //             Icons.emergency,
              //             color: ambulanceCount > 0 ? Colors.teal : Colors.orange,
              //             size: 20,
              //           ),
              //           const SizedBox(width: 8),
              //           Column(
              //             crossAxisAlignment: CrossAxisAlignment.start,
              //             children: [
              //               Text(
              //                 'Ambulance Services',
              //                 style: TextStyle(
              //                   fontSize: 12,
              //                   color: Colors.grey[600],
              //                 ),
              //               ),
              //               const SizedBox(height: 2),
              //               Text(
              //                 ambulanceCount > 0 
              //                     ? '$ambulanceCount ambulance${ambulanceCount == 1 ? '' : 's'} available'
              //                     : 'Checking availability...',
              //                 style: TextStyle(
              //                   fontSize: 15,
              //                   fontWeight: FontWeight.w600,
              //                   color: ambulanceCount > 0 ? Colors.teal : Colors.orange,
              //                 ),
              //               ),
              //             ],
              //           ),
              //         ],
              //       ),
              //       Container(
              //         padding: const EdgeInsets.symmetric(
              //           horizontal: 12,
              //           vertical: 6,
              //         ),
              //         decoration: BoxDecoration(
              //           color: Colors.red.withOpacity(0.1),
              //           borderRadius: BorderRadius.circular(20),
              //         ),
              //         child: const Row(
              //           children: [
              //             Text(
              //               'View Ambulances',
              //               style: TextStyle(
              //                 fontSize: 12,
              //                 fontWeight: FontWeight.w600,
              //                 color: Colors.red,
              //               ),
              //             ),
              //             SizedBox(width: 4),
              //             Icon(
              //               Icons.arrow_forward_ios,
              //               size: 12,
              //               color: Colors.red,
              //             ),
              //           ],
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
              
              const SizedBox(height: 16),
              
              // Hospital Details
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDetailRow(
                    Icons.location_city,
                    hospital['Address'] ?? 'Address not available',
                  ),
                  const SizedBox(height: 8),
                  _buildDetailRow(
                    Icons.phone,
                    hospital['Contact_no'].toString() ?? 'Phone not available',
                  ),
                  const SizedBox(height: 8),
                  if (hospital['Email'] != null && hospital['Email'].toString().isNotEmpty)
                    _buildDetailRow(
                      Icons.email,
                      hospital['Email'] ?? '',
                    ),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // Action Buttons
              Row(
                children: [
                  // Expanded(
                  //   child: OutlinedButton.icon(
                  //     onPressed: () => _callHospital(phone),
                  //     icon: const Icon(Icons.call, size: 18),
                  //     label: const Text('Call Hospital'),
                  //     style: OutlinedButton.styleFrom(
                  //       padding: const EdgeInsets.symmetric(vertical: 12),
                  //       shape: RoundedRectangleBorder(
                  //         borderRadius: BorderRadius.circular(12),
                  //       ),
                  //       side: const BorderSide(color: Colors.green),
                  //     ),
                  //   ),
                  // ),
                  // const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AmbulanceListPage(
                              hospitalId: hospital['id'],
                              hospitalName: hospital['HospitalName'] ?? 'Hospital',
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      icon: const Icon(Icons.emergency, size: 18),
                      label: const Text('Book Ambulance'),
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

  Widget _buildDetailRow(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 16,
          color: Colors.grey[600],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLoadingSkeleton() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 4,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 12),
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
                          const SizedBox(height: 8),
                          Container(
                            width: 100,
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
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Nearby Hospitals with Ambulances',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.red,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          // Search and Filter Bar
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Column(
              children: [
                // Search Bar
                Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    onChanged: (value) {
                      setState(() => _searchQuery = value);
                    },
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                      hintText: 'Search hospitals by name or address...',
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear, color: Colors.grey),
                              onPressed: () {
                                setState(() => _searchQuery = '');
                              },
                            )
                          : null,
                    ),
                  ),
                ),
                
                const SizedBox(height: 12),
                
                // Sort Options
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Sort by:',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[700],
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _sortBy,
                            icon: const Icon(Icons.arrow_drop_down, size: 20),
                            items: [
                              DropdownMenuItem(
                                value: 'distance',
                                child: Row(
                                  children: [
                                    const Icon(Icons.location_on, size: 16),
                                    const SizedBox(width: 6),
                                    const Text('Distance'),
                                  ],
                                ),
                              ),
                              DropdownMenuItem(
                                value: 'name',
                                child: Row(
                                  children: [
                                    const Icon(Icons.sort_by_alpha, size: 16),
                                    const SizedBox(width: 6),
                                    const Text('Name'),
                                  ],
                                ),
                              ),
                              DropdownMenuItem(
                                value: 'ambulances',
                                child: Row(
                                  children: [
                                    const Icon(Icons.emergency, size: 16),
                                    const SizedBox(width: 6),
                                    const Text('Ambulances'),
                                  ],
                                ),
                              ),
                            ],
                            onChanged: (String? newValue) {
                              if (newValue != null) {
                                setState(() => _sortBy = newValue);
                                _fetchHospitals();
                              }
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Hospital Count
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.local_hospital,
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
                Text(
                  '${filteredHospitals.length} hospitals',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ),
          
          // Hospital List
          Expanded(
            child: isLoading
                ? _buildLoadingSkeleton()
                : filteredHospitals.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.local_hospital_outlined,
                              size: 80,
                              color: Colors.grey[300],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              _searchQuery.isEmpty
                                  ? 'No hospitals within 5 km'
                                  : 'No hospitals match your search',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Try expanding your search area',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[500],
                              ),
                            ),
                            const SizedBox(height: 20),
                            ElevatedButton.icon(
                              onPressed: _fetchHospitals,
                              icon: const Icon(Icons.refresh),
                              label: const Text('Refresh'),
                            ),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: _fetchHospitals,
                        color: Colors.red,
                        child: ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: filteredHospitals.length,
                          itemBuilder: (context, index) {
                            return _buildHospitalCard(filteredHospitals[index]);
                          },
                        ),
                      ),
          ),
          
          // Emergency Contact Footer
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
                    Icons.warning_amber,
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
                        'Emergency?',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                          color: Colors.red,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Call 108 for immediate emergency ambulance service',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.red,
                          fontWeight: FontWeight.w600,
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