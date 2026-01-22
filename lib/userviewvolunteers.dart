// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:vitasafe/reg_api.dart';

// class NearbyVolunteersPage extends StatefulWidget {
//   const NearbyVolunteersPage({super.key});

//   @override
//   State<NearbyVolunteersPage> createState() => _NearbyVolunteersPageState();
// }

// class _NearbyVolunteersPageState extends State<NearbyVolunteersPage> {
//   final Dio dio = Dio();

//   List<dynamic> nearbyVolunteers = [];
//   bool loading = true;

//   @override
//   void initState() {
//     super.initState();
//     _fetchNearbyVolunteers();
//   }

//   // 📍 Fetch volunteers and filter within 5 KM
//   Future<void> _fetchNearbyVolunteers() async {
//     try {
//       // Request location permission
//       LocationPermission permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied ||
//           permission == LocationPermission.deniedForever) {
//         return;
//       }

//       // Get current position
//       Position position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high,
//       );

//       // API call
//       Response response = await dio.get('$baseurl/UserViewVolunteers');

//       List<dynamic> allVolunteers = response.data;

//       // Filter volunteers within 5 KM
//       nearbyVolunteers = allVolunteers.where((v) {
//         if (v['latitude'] == null || v['longitude'] == null) return false;

//         double distance = Geolocator.distanceBetween(
//           position.latitude,
//           position.longitude,
//           v['latitude'],
//           v['longitude'],
//         );

//         return distance <= 5000; // 5 KM
//       }).toList();
//     } catch (e) {
//       debugPrint('Error: $e');
//     }

//     setState(() => loading = false);
//   }

//   // 📞 Open dialpad
//    Future<void> _makePhoneCall(String phoneNumber) async {
//   final Uri uri = Uri.parse('tel:$phoneNumber');
//   await launchUrl(uri, mode: LaunchMode.externalApplication);
// }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Nearby Volunteers'),
//         centerTitle: true,
//       ),
//       body: loading
//           ? const Center(child: CircularProgressIndicator())
//           : nearbyVolunteers.isEmpty
//               ? const Center(
//                   child: Text(
//                     'No volunteers within 5 KM',
//                     style: TextStyle(fontSize: 16),
//                   ),
//                 )
//               : ListView.builder(
//                   itemCount: nearbyVolunteers.length,
//                   itemBuilder: (context, index) {
//                     final v = nearbyVolunteers[index];

//                     return Card(
//                       margin: const EdgeInsets.symmetric(
//                           horizontal: 10, vertical: 6),
//                       elevation: 3,
//                       child: ListTile(
//                         leading: const CircleAvatar(
//                           backgroundColor: Colors.green,
//                           child: Icon(Icons.volunteer_activism,
//                               color: Colors.white),
//                         ),
//                         title: Text(
//                           v['Name'] ?? 'Unknown',
//                           style: const TextStyle(
//                               fontWeight: FontWeight.bold),
//                         ),
//                         subtitle: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             const SizedBox(height: 4),
//                             Text('Skills: ${v['Skills'] ?? '-'}'),
//                             Text('Phone: ${v['Phone'] ?? '-'}'),
//                           ],
//                         ),
//                         trailing: IconButton(
//                           icon: const Icon(Icons.call, color: Colors.green),
//                           onPressed: () {
//                             if (v['Phone'] != null) {
//                               _makePhoneCall(v['Phone'].toString());
//                             }
//                           },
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
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:vitasafe/reg_api.dart';

class NearbyVolunteersPage extends StatefulWidget {
  const NearbyVolunteersPage({super.key});

  @override
  State<NearbyVolunteersPage> createState() => _NearbyVolunteersPageState();
}

class _NearbyVolunteersPageState extends State<NearbyVolunteersPage> {
  final Dio dio = Dio();
  final ScrollController _scrollController = ScrollController();

  List<dynamic> nearbyVolunteers = [];
  List<dynamic> filteredVolunteers = [];
  bool loading = true;
  Position? currentPosition;
  String _searchQuery = '';
  String _selectedSkill = 'All';
  List<String> _availableSkills = ['All'];

  @override
  void initState() {
    super.initState();
    _fetchNearbyVolunteers();
  }

  Future<void> _fetchNearbyVolunteers() async {
    try {
      setState(() => loading = true);
      
      // Request location permission
      LocationPermission permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        _showLocationError();
        return;
      }

      // Get current position
      currentPosition = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium,
      );

      // API call
      Response response = await dio.get('$baseurl/UserViewVolunteers');

      List<dynamic> allVolunteers = response.data;

      // Filter volunteers within 5 KM and extract unique skills
      List<dynamic> volunteers = [];
      Set<String> skills = {'All'};
      
      for (var v in allVolunteers) {
        if (v['latitude'] == null || v['longitude'] == null) continue;

        double distance = Geolocator.distanceBetween(
          currentPosition!.latitude,
          currentPosition!.longitude,
          v['latitude'],
          v['longitude'],
        );

        if (distance <= 5000) { // 5 KM
          v['distance'] = (distance / 1000).toStringAsFixed(1); // Convert to KM
          volunteers.add(v);
          
          // Extract skills
          if (v['Skills'] != null && v['Skills'].toString().isNotEmpty) {
            String skill = v['Skills'].toString().trim();
            skills.add(skill);
          }
        }
      }

      // Sort by distance
      volunteers.sort((a, b) {
        double distA = double.tryParse(a['distance'] ?? '100') ?? 100;
        double distB = double.tryParse(b['distance'] ?? '100') ?? 100;
        return distA.compareTo(distB);
      });

      setState(() {
        nearbyVolunteers = volunteers;
        filteredVolunteers = List.from(volunteers);
        _availableSkills = skills.toList();
        loading = false;
      });
    } catch (e) {
      debugPrint('Error: $e');
      setState(() => loading = false);
      _showErrorSnackBar('Failed to fetch volunteers');
    }
  }

  void _filterVolunteers() {
    List<dynamic> result = nearbyVolunteers;

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      result = result.where((v) {
        final name = v['Name']?.toString().toLowerCase() ?? '';
        final skills = v['Skills']?.toString().toLowerCase() ?? '';
        return name.contains(_searchQuery.toLowerCase()) ||
               skills.contains(_searchQuery.toLowerCase());
      }).toList();
    }

    // Filter by skill
    if (_selectedSkill != 'All') {
      result = result.where((v) {
        final skill = v['Skills']?.toString().trim() ?? '';
        return skill == _selectedSkill;
      }).toList();
    }

    setState(() => filteredVolunteers = result);
  }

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

  // void _sendMessage(String phoneNumber) async {
  //   final Uri uri = Uri.parse('sms:$phoneNumber');
  //   if (await canLaunchUrl(uri)) {
  //     await launchUrl(uri, mode: LaunchMode.externalApplication);
  //   } else {
  //     _showErrorSnackBar('Could not launch messaging app');
  //   }
  // }

  void _showLocationError() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.location_off, color: Colors.red),
            SizedBox(width: 10),
            Text('Location Access Required'),
          ],
        ),
        content: const Text(
          'This app needs location access to find nearby volunteers. '
          'Please enable location services in your device settings.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              await Geolocator.openAppSettings();
            },
            child: const Text('Open Settings'),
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

  Widget _buildVolunteerCard(dynamic volunteer) {
    final distance = volunteer['distance'] ?? '0.0';
    final phone = volunteer['Phone']?.toString() ?? '';
    final skills = volunteer['Skills']?.toString() ?? 'Not specified';
    
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with avatar and distance
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.teal.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.volunteer_activism,
                    color: Colors.teal,
                    size: 30,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        volunteer['Name'] ?? 'Anonymous Volunteer',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      // Distance chip
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.teal.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.location_on,
                              color: Colors.teal,
                              size: 14,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '$distance km away',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.teal,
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
            
            const SizedBox(height: 16),
            
            // Skills Section
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.psychology,
                  size: 18,
                  color: Colors.orange,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Skills',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[700],
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        skills,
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
            ),
            
            const SizedBox(height: 12),
            
            // Contact Section
            if (phone.isNotEmpty)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.phone,
                    size: 18,
                    color: Colors.green,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Contact',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[700],
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          phone,
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            
            const SizedBox(height: 20),
            
            // Action Buttons
            Row(
              children: [
                // Expanded(
                //   child: OutlinedButton.icon(
                //     onPressed: () => _sendMessage(phone),
                //     icon: const Icon(Icons.message, size: 16),
                //     label: const Text('Message'),
                //     style: OutlinedButton.styleFrom(
                //       padding: const EdgeInsets.symmetric(vertical: 10),
                //       shape: RoundedRectangleBorder(
                //         borderRadius: BorderRadius.circular(10),
                //       ),
                //       side: const BorderSide(color: Colors.teal),
                //     ),
                //   ),
                // ),
                // const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _makePhoneCall(phone),
                    icon: const Icon(Icons.call, size: 16),
                    label: const Text('Call Now'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingSkeleton() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 3,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          elevation: 2,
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
                const SizedBox(height: 16),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Nearby Volunteers',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black87),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _fetchNearbyVolunteers,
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
                      _filterVolunteers();
                    },
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                      hintText: 'Search volunteers by name or skills...',
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear, color: Colors.grey),
                              onPressed: () {
                                setState(() => _searchQuery = '');
                                _filterVolunteers();
                              },
                            )
                          : null,
                    ),
                  ),
                ),
                
                const SizedBox(height: 12),
                
                // Skills Filter
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _availableSkills.map((skill) {
                      final isSelected = skill == _selectedSkill;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(skill),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() => _selectedSkill = selected ? skill : 'All');
                            _filterVolunteers();
                          },
                          selectedColor: Colors.teal.withOpacity(0.2),
                          checkmarkColor: Colors.teal,
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.teal : Colors.grey[700],
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(
                              color: isSelected ? Colors.teal : Colors.grey[300]!,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          
          // Volunteer Count
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.people,
                      color: Colors.teal,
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
                  '${filteredVolunteers.length} volunteers',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.teal,
                  ),
                ),
              ],
            ),
          ),
          
          // Volunteers List
          Expanded(
            child: loading
                ? _buildLoadingSkeleton()
                : filteredVolunteers.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.people_outline,
                              size: 80,
                              color: Colors.grey[300],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              _searchQuery.isNotEmpty || _selectedSkill != 'All'
                                  ? 'No volunteers match your search'
                                  : 'No volunteers found within 5 km',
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
                            OutlinedButton.icon(
                              onPressed: _fetchNearbyVolunteers,
                              icon: const Icon(Icons.refresh),
                              label: const Text('Refresh'),
                            ),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: _fetchNearbyVolunteers,
                        color: Colors.teal,
                        child: ListView.builder(
                          controller: _scrollController,
                          padding: const EdgeInsets.all(16),
                          itemCount: filteredVolunteers.length,
                          itemBuilder: (context, index) {
                            return _buildVolunteerCard(filteredVolunteers[index]);
                          },
                        ),
                      ),
          ),
          
          // Information Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.1),
              border: Border(
                top: BorderSide(color: Colors.teal.withOpacity(0.2)),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: Colors.teal,
                  size: 18,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Volunteers can assist with emergencies, first aid, and disaster response.',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.teal[800],
                    ),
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