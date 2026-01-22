// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:vitasafe/VehicleBook.dart';
// import 'package:vitasafe/reg_api.dart';

// class AmbulanceListPage extends StatefulWidget {
//   final int hospitalId;
//   final String hospitalName;

//   const AmbulanceListPage({
//     super.key,
//     required this.hospitalId,
//     required this.hospitalName,
//   });

//   @override
//   State<AmbulanceListPage> createState() => _AmbulanceListPageState();
// }

// class _AmbulanceListPageState extends State<AmbulanceListPage> {
//   List ambulances = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _fetchAmbulances();
//   }

//   Future<void> _fetchAmbulances() async {
//     try {
//       final response = await Dio().get(
//         '$baseurl/ambulance_view/${widget.hospitalId}',
//       );

//       print(response.data);

//       if (response.statusCode == 200) {
//         setState(() {
//           ambulances = response.data;
//           isLoading = false;
//         });
//       }
//     } catch (e) {
//       print("Error fetching ambulances: $e");
//       setState(() => isLoading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Ambulances - ${widget.hospitalName}"),
//         backgroundColor: Colors.blue,
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : ambulances.isEmpty
//               ? const Center(child: Text("No Ambulances Available"))
//               : ListView.builder(
//                   itemCount: ambulances.length,
//                   itemBuilder: (context, index) {
//                     final amb = ambulances[index];

//                     return Card(
//                       elevation: 3,
//                       margin: const EdgeInsets.symmetric(
//                           vertical: 8, horizontal: 12),
//                       child: ListTile(
//                         title: Text(
//                           "Ambulance #${amb['id']}",
//                           style: const TextStyle(
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         subtitle: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text("Driver: ${amb['Driver_name'] ?? 'N/A'}"),
//                             Text("Vehicle No: ${amb['Vehicle_no'] ?? 'N/A'}"),
//                             Text("Contact: ${amb['Contact_no'] ?? 'N/A'}"),
//                           ],
//                         ),
//                         trailing: ElevatedButton(
//                           onPressed: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) =>
//                                     VehicleBookingPage(
//                                       ambulanceId: amb['id'],
//                                     ),
//                               ),
//                             );
//                           },
//                           child: const Text("BOOK"),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//     );
//   }
// }


// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:vitasafe/VehicleBook.dart';
// import 'package:vitasafe/reg_api.dart';
// import 'package:url_launcher/url_launcher.dart';

// class AmbulanceListPage extends StatefulWidget {
//   final int hospitalId;
//   final String hospitalName;

//   const AmbulanceListPage({
//     super.key,
//     required this.hospitalId,
//     required this.hospitalName,
//   });

//   @override
//   State<AmbulanceListPage> createState() => _AmbulanceListPageState();
// }

// class _AmbulanceListPageState extends State<AmbulanceListPage> {
//   List ambulances = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _fetchAmbulances();
//   }

//   Future<void> _fetchAmbulances() async {
//     try {
//       final response = await Dio().get(
//         '$baseurl/ambulance_view/${widget.hospitalId}',
//       );

//       if (response.statusCode == 200) {
//         setState(() {
//           ambulances = response.data;
//           isLoading = false;
//         });
//       }
//     } catch (e) {
//       debugPrint("Error fetching ambulances: $e");
//       setState(() => isLoading = false);
//     }
//   }

//  Future<void> _makePhoneCall(String phoneNumber) async {
//   final Uri uri = Uri.parse('tel:$phoneNumber');
//   await launchUrl(uri, mode: LaunchMode.externalApplication);
// }


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Ambulances - ${widget.hospitalName}"),
//         backgroundColor: Colors.blue,
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : ambulances.isEmpty
//               ? const Center(child: Text("No Ambulances Available"))
//               : ListView.builder(
//                   itemCount: ambulances.length,
//                   itemBuilder: (context, index) {
//                     final amb = ambulances[index];
//                     final String phone =
//                         amb['Contact_no']?.toString() ?? '';

//                     return Card(
//                       elevation: 3,
//                       margin: const EdgeInsets.symmetric(
//                         vertical: 8,
//                         horizontal: 12,
//                       ),
//                       child: ListTile(
//                         title: Text(
//                           "Ambulance #${amb['id']}",
//                           style: const TextStyle(
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         subtitle: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text("Driver: ${amb['Driver_name'] ?? 'N/A'}"),
//                             Text("Vehicle No: ${amb['Vehicle_no'] ?? 'N/A'}"),
//                             Text("Contact: $phone"),
//                           ],
//                         ),

//                         /// ✅ FIXED TRAILING (NO OVERFLOW)
//                         trailing: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             ElevatedButton(
//                               onPressed: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                     builder: (context) =>
//                                         VehicleBookingPage(
//                                       ambulanceId: amb['id'],
//                                     ),
//                                   ),
//                                 );
//                               },
//                               child: const Text("BOOK"),
//                             ),
//                             const SizedBox(width: 6),
//                             IconButton(
//                               icon: const Icon(
//                                 Icons.call,
//                                 color: Colors.green,
//                               ),
//                               onPressed: phone.isEmpty
//                                   ? null
//                                   : () => _makePhoneCall(phone),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:vitasafe/VehicleBook.dart';
import 'package:vitasafe/reg_api.dart';
import 'package:url_launcher/url_launcher.dart';

class AmbulanceListPage extends StatefulWidget {
  final int hospitalId;
  final String hospitalName;

  const AmbulanceListPage({
    super.key,
    required this.hospitalId,
    required this.hospitalName,
  });

  @override
  State<AmbulanceListPage> createState() => _AmbulanceListPageState();
}

class _AmbulanceListPageState extends State<AmbulanceListPage> {
  List ambulances = [];
  bool isLoading = true;
  bool _isRefreshing = false;
  String _searchQuery = '';
  String _selectedStatus = 'All';

  @override
  void initState() {
    super.initState();
    _fetchAmbulances();
  }

  Future<void> _fetchAmbulances() async {
    try {
      setState(() => _isRefreshing = true);
      
      final response = await Dio().get(
        '$baseurl/ambulance_view/${widget.hospitalId}',
      );

      if (response.statusCode == 200) {
        setState(() {
          ambulances = response.data;
          isLoading = false;
          _isRefreshing = false;
        });
      }
    } catch (e) {
      debugPrint("Error fetching ambulances: $e");
      setState(() {
        isLoading = false;
        _isRefreshing = false;
      });
      _showErrorSnackBar('Failed to load ambulances');
    }
  }

  List get filteredAmbulances {
    List result = ambulances;

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      result = result.where((amb) {
        final driverName = amb['Driver_name']?.toString().toLowerCase() ?? '';
        final vehicleNo = amb['Vehicle_no']?.toString().toLowerCase() ?? '';
        return driverName.contains(_searchQuery.toLowerCase()) ||
               vehicleNo.contains(_searchQuery.toLowerCase());
      }).toList();
    }

    // Filter by status (if available in data)
    if (_selectedStatus != 'All') {
      // Assuming status field exists, adjust if different
      result = result.where((amb) {
        final status = amb['status']?.toString().toLowerCase() ?? 'available';
        return status == _selectedStatus.toLowerCase();
      }).toList();
    }

    return result;
  }

// String sanitizePhone(String phone) {
//   // Remove all non-digit characters except leading +
//   return phone.replaceAll(RegExp(r'[^0-9+]'), '');
// }

// Future<void> _makePhoneCall(String phoneNumber) async {
//   final sanitized = sanitizePhone(phoneNumber);
//   final Uri uri = Uri.parse('tel:$sanitized');
//   if (await canLaunchUrl(uri)) {
//     await launchUrl(uri, mode: LaunchMode.externalApplication);
//   } else {
//     _showSnackBar('Could not launch phone app. Invalid number: $sanitized');
//   }
// }
String sanitizePhone(String phone) {
  // Remove all non-digit characters except leading +
  return phone.replaceAll(RegExp(r'[^0-9+]'), '');
}

Future<void> _makePhoneCall(String phoneNumber) async {
  final sanitized = sanitizePhone(phoneNumber);
  final Uri uri = Uri.parse('tel:$sanitized');
  try {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (e) {
    // If launching fails, show a dialog with the number to copy
    _showPhoneFallback(sanitized);
  }
}

void _showPhoneFallback(String sanitizedNumber) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Cannot Launch Dialer'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Unable to open the phone dialer. Please copy the number and dial manually:'),
          const SizedBox(height: 8),
          SelectableText(
            sanitizedNumber,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}
  Widget _buildAmbulanceCard(Map<String, dynamic> ambulance) {
    final driverName = ambulance['Driver_name']?.toString() ?? 'Not assigned';
    final vehicleNo = ambulance['Vehicle_no']?.toString() ?? 'N/A';
    final phone = ambulance['Contact_no']?.toString() ?? '';
    final ambulanceId = ambulance['id']?.toString() ?? 'N/A';
    
    // Determine ambulance status/type if available
    final ambulanceType = ambulance['type']?.toString() ?? 'Standard';
    final isAvailable = ambulance['status']?.toString().toLowerCase() != 'busy';

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white,
              Colors.grey[50]!,
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with ambulance info
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.emergency,
                      color: Colors.red,
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Ambulance #$ambulanceId',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: isAvailable 
                                    ? Colors.green.withOpacity(0.1)
                                    : Colors.orange.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 8,
                                    height: 8,
                                    margin: const EdgeInsets.only(right: 4),
                                    decoration: BoxDecoration(
                                      color: isAvailable ? Colors.green : Colors.orange,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  Text(
                                    isAvailable ? 'Available' : 'Busy',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: isAvailable ? Colors.green : Colors.orange,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          ambulanceType,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 20),
              
              // Ambulance Details
              Column(
                children: [
                  _buildDetailRow(
                    icon: Icons.person,
                    title: 'Driver',
                    value: driverName,
                  ),
                  const SizedBox(height: 12),
                  _buildDetailRow(
                    icon: Icons.directions_car,
                    title: 'Vehicle Number',
                    value: vehicleNo,
                  ),
                  const SizedBox(height: 12),
                  _buildDetailRow(
                    icon: Icons.phone,
                    title: 'Contact',
                    value: phone.isNotEmpty ? phone : 'Not available',
                  ),
                ],
              ),
              
              const SizedBox(height: 20),
              
              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: phone.isNotEmpty
                          ? () => _makePhoneCall(phone)
                          : null,
                      icon: const Icon(Icons.call, size: 18),
                      label: const Text('Call Driver'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        side: const BorderSide(color: Colors.teal),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: isAvailable
                          ? () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => VehicleBookingPage(
                                    ambulanceId: ambulance['id'],
                                    hospitalName: widget.hospitalName,
                                  ),
                                ),
                              );
                            }
                          : null,
                      icon: const Icon(Icons.calendar_today, size: 18),
                      label: const Text('Book Now'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              
              // Additional Information
              if (ambulance['features'] != null || ambulance['description'] != null)
                Column(
                  children: [
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(Icons.info_outline, size: 16, color: Colors.blue),
                              SizedBox(width: 8),
                              Text(
                                'Features',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.blue,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            ambulance['features']?.toString() ?? 
                            ambulance['description']?.toString() ??
                            'Standard medical equipment',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[700],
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
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 18,
          color: Colors.grey[600],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLoadingSkeleton() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 3,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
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
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 150,
                            height: 20,
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            width: 100,
                            height: 16,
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
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  height: 16,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  width: 200,
                  height: 16,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
          ),
        );
      },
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
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Available Ambulances',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.white,
              ),
            ),
            Text(
              widget.hospitalName,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.white70,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
        centerTitle: false,
        backgroundColor: Colors.red,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _fetchAmbulances,
            tooltip: 'Refresh',
          ),
        ],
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
                      hintText: 'Search by driver name or vehicle number...',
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
              ],
            ),
          ),
          
          // Ambulance Count
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.emergency,
                      color: Colors.red,
                      size: 18,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Emergency Vehicles',
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                Text(
                  '${filteredAmbulances.length} available',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ),
          
          // Ambulances List
          Expanded(
            child: isLoading
                ? _buildLoadingSkeleton()
                : filteredAmbulances.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.airport_shuttle,
                              size: 80,
                              color: Colors.grey[300],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              _searchQuery.isNotEmpty
                                  ? 'No ambulances match your search'
                                  : 'No ambulances available',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Check back later or contact the hospital directly',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[500],
                              ),
                            ),
                            const SizedBox(height: 20),
                            OutlinedButton.icon(
                              onPressed: _fetchAmbulances,
                              icon: const Icon(Icons.refresh),
                              label: const Text('Refresh'),
                            ),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: _fetchAmbulances,
                        color: Colors.red,
                        child: ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: filteredAmbulances.length,
                          itemBuilder: (context, index) {
                            return _buildAmbulanceCard(filteredAmbulances[index]);
                          },
                        ),
                      ),
          ),
          
          // Emergency Contact Info
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.05),
              border: Border(
                top: BorderSide(color: Colors.red.withOpacity(0.2)),
              ),
            ),
            child: Row(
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
                        'Call 108 for immediate emergency services',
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