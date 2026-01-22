// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:vitasafe/reg_api.dart'; // contains baseurl

// class BloodDonationVolunteerPage extends StatefulWidget {
//   final int volunteerId;

//   const BloodDonationVolunteerPage({
//     super.key,
//     required this.volunteerId,
//   });

//   @override
//   State<BloodDonationVolunteerPage> createState() =>
//       _BloodDonationVolunteerPageState();
// }

// class _BloodDonationVolunteerPageState
//     extends State<BloodDonationVolunteerPage> {
//   List<dynamic> requests = [];
//   bool isLoading = true;

//   final Dio dio = Dio();

//   @override
//   void initState() {
//     super.initState();
//     fetchBloodRequests();
//   }

//   /// 🔹 Fetch blood requests (backend filters within 5 km)
//   Future<void> fetchBloodRequests() async {
//     try {
//       final response = await dio.get(
//         "$baseurl/requests",
//         queryParameters: {"volunteer_id": widget.volunteerId},
//       );

//       if (response.statusCode == 200) {
//         setState(() {
//           requests = response.data;
//           isLoading = false;
//         });
//         print(requests);
//       }
//     } catch (e) {
//       debugPrint("Fetch error: $e");
//       setState(() => isLoading = false);
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Failed to fetch requests")),
//       );
//     }
//   }

//   /// 🔹 Accept a blood request
//   Future<void> acceptRequest(int requestId) async {
//     try {
//       final response = await dio.post(
//         "$baseurl/acceptrequest/$requestId",
//         data: {"VolunteerID": widget.volunteerId},
//       );

//       if (response.statusCode == 200) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Request Accepted")),
//         );
//         fetchBloodRequests(); // refresh list
//       }
//     } catch (e) {
//       debugPrint("Accept error: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Accept failed")),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Nearby Blood Requests"),
//         backgroundColor: Colors.redAccent,
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : requests.isEmpty
//               ? const Center(
//                   child: Text(
//                     "No nearby blood requests",
//                     style: TextStyle(fontSize: 16),
//                   ),
//                 )
//               : ListView.builder(
//                   padding: const EdgeInsets.all(12),
//                   itemCount: requests.length,
//                   itemBuilder: (context, index) {
//                     final req = requests[index];

//                     return Card(
//                       elevation: 4,
//                       margin: const EdgeInsets.only(bottom: 12),
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               children: [
//                                 CircleAvatar(
//                                   backgroundColor:
//                                       Colors.redAccent.shade100,
//                                   child: const Icon(
//                                     Icons.bloodtype,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                                 const SizedBox(width: 10),
//                                 Expanded(
//                                   child: Text(
//                                     "Blood Group: ${req['Bloodgroup']}",
//                                     style: const TextStyle(
//                                         fontWeight: FontWeight.bold,
//                                         fontSize: 16),
//                                   ),
//                                 ),
//                                 ElevatedButton(
//                                   onPressed: req['status'] == "Accepted"
//                                       ? null
//                                       : () => acceptRequest(req['id']),
//                                   style: ElevatedButton.styleFrom(
//                                     backgroundColor: Colors.redAccent,
//                                   ),
//                                   child: Text(req['status'] == "Accepted"
//                                       ? "Accepted"
//                                       : "Accept"),
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(height: 8),
//                             Text("Status: ${req['status']}"),
//                             const SizedBox(height: 4),
//                             Text("User: ${req['user_name']}"),
//                             // Text("Email: ${req['user_email']}"),
//                             Text("Contact: ${req['user_no']}"),
//                             // Text("DOB: ${req['user_dob']}"),
//                             const SizedBox(height: 4),
//                             // if (req['volunteer_name'] != "")
//                               // Column(
//                               //   crossAxisAlignment:
//                               //       CrossAxisAlignment.start,
//                               //   children: [
//                               //     const Divider(),
//                               //     Text(
//                               //         "Volunteer: ${req['volunteer_name']}"),
//                               //     Text(
//                               //         "Volunteer Email: ${req['volunteer_email']}"),
//                               //     Text(
//                               //         "Volunteer Phone: ${req['volunteer_phone']}"),
//                               //   ],
//                               // ),
//                             const SizedBox(height: 4),
//                             Text(
//                                 "Location: ${req['user_latitude']}, ${req['user_longitude']}"),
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
import 'package:vitasafe/reg_api.dart'; // contains baseurl
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';

class BloodDonationVolunteerPage extends StatefulWidget {
  final int volunteerId;
  final String? volunteerName;

  const BloodDonationVolunteerPage({
    super.key,
    required this.volunteerId,
    this.volunteerName,
  });

  @override
  State<BloodDonationVolunteerPage> createState() =>
      _BloodDonationVolunteerPageState();
}

class _BloodDonationVolunteerPageState
    extends State<BloodDonationVolunteerPage> {
  List<dynamic> requests = [];
  bool isLoading = true;
  bool _isRefreshing = false;
  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Active', 'Accepted', 'Completed'];

  final Dio dio = Dio();

  @override
  void initState() {
    super.initState();
    fetchBloodRequests();
  }

  /// 🔹 Fetch blood requests (backend filters within 5 km)
  Future<void> fetchBloodRequests() async {
    setState(() => _isRefreshing = true);
    
    try {
      final response = await dio.get(
        "$baseurl/requests",
        queryParameters: {"volunteer_id": widget.volunteerId},
      );

      if (response.statusCode == 200) {
        setState(() {
          requests = response.data;
          isLoading = false;
          _isRefreshing = false;
        });
      }
    } catch (e) {
      debugPrint("Fetch error: $e");
      setState(() {
        isLoading = false;
        _isRefreshing = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Failed to fetch requests"),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    }
  }

  /// 🔹 Accept a blood request
  Future<void> acceptRequest(int requestId) async {
    setState(() {
      // Update UI optimistically
      final index = requests.indexWhere((req) => req['id'] == requestId);
      if (index != -1) {
        requests[index]['status'] = "Accepted";
      }
    });

    try {
      final response = await dio.post(
        "$baseurl/acceptrequest/$requestId",
        data: {"VolunteerID": widget.volunteerId},
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text("🎉 You're a hero! Request accepted successfully"),
              ],
            ),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
        await fetchBloodRequests(); // refresh list
      }
    } catch (e) {
      debugPrint("Accept error: $e");
      // Revert optimistic update
      await fetchBloodRequests();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Failed to accept request. Please try again."),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
        return Color(0xFF10B981);
      case 'completed':
        return Color(0xFF3B82F6);
      case 'active':
      default:
        return Color(0xFFEF4444);
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
        return Iconsax.tick_circle;
      case 'completed':
        return Iconsax.check;
      case 'active':
      default:
        return Iconsax.clock;
    }
  }

  List<dynamic> get _filteredRequests {
    if (_selectedFilter == 'All') return requests;
    return requests
        .where((req) => req['status']?.toLowerCase() == _selectedFilter.toLowerCase())
        .toList();
  }

  Widget _buildInfoRow(IconData icon, String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: Color(0xFF6B7280)),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF6B7280),
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: valueColor ?? Color(0xFF1F2937),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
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
              Color(0xFFEF4444).withOpacity(0.08),
              Color(0xFFDC2626).withOpacity(0.03),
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
                      icon: Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFFDC2626)),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Blood Donation Requests",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "Urgent blood requests within 5km radius",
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
                        color: Color(0xFFFEE2E2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Icon(Iconsax.heart, size: 16, color: Color(0xFFDC2626)),
                          SizedBox(width: 6),
                          Text(
                            "${_filteredRequests.length}",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFDC2626),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Welcome Card
              Padding(
                padding: EdgeInsets.all(20),
                child: Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFFFEE2E2),
                        Color(0xFFFECACA),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Color(0xFFFCA5A5)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Iconsax.heart_tick,
                          size: 30,
                          color: Color(0xFFDC2626),
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Welcome, ${widget.volunteerName ?? 'Hero'}!",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF991B1B),
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "You're saving lives today. Thank you for being a donor!",
                              style: TextStyle(
                                color: Color(0xFF92400E),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Filters
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                color: Colors.white,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _filters.map((filter) {
                      final isSelected = filter == _selectedFilter;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedFilter = filter;
                          });
                        },
                        child: Container(
                          margin: EdgeInsets.only(right: 8),
                          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: isSelected ? Color(0xFFDC2626) : Color(0xFFF3F4F6),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isSelected ? Color(0xFFDC2626) : Color(0xFFE5E7EB),
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                _getStatusIcon(filter),
                                size: 14,
                                color: isSelected ? Colors.white : _getStatusColor(filter),
                              ),
                              SizedBox(width: 6),
                              Text(
                                filter,
                                style: TextStyle(
                                  color: isSelected ? Colors.white : Color(0xFF6B7280),
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),

              Expanded(
                child: RefreshIndicator(
                  onRefresh: fetchBloodRequests,
                  color: Color(0xFFDC2626),
                  child: isLoading
                      ? _buildLoadingState()
                      : _filteredRequests.isEmpty
                          ? _buildEmptyState()
                          : ListView.builder(
                              padding: EdgeInsets.all(20),
                              itemCount: _filteredRequests.length,
                              itemBuilder: (context, index) {
                                final req = _filteredRequests[index];
                                return _buildRequestCard(req, index);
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

  Widget _buildRequestCard(Map<String, dynamic> req, int index) {
    final status = req['status'] ?? 'Active';
    final statusColor = _getStatusColor(status);
    final isAccepted = status.toLowerCase() == 'accepted';
    final isCompleted = status.toLowerCase() == 'completed';
    final bloodGroup = req['Bloodgroup'] ?? 'Unknown';
    final isUrgent = index < 2; // First two requests are considered urgent

    return Container(
      margin: EdgeInsets.only(bottom: 16),
      child: Card(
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
          child: Column(
            children: [
              // Header with status and blood group
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: Row(
                  children: [
                    // Blood Group Badge
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.red.shade200),
                      ),
                      child: Center(
                        child: Text(
                          bloodGroup,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                "Blood Donation Request",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1F2937),
                                ),
                              ),
                              if (isUrgent && !isAccepted && !isCompleted) ...[
                                SizedBox(width: 8),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    "URGENT",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(_getStatusIcon(status), size: 14, color: statusColor),
                              SizedBox(width: 6),
                              Text(
                                status,
                                style: TextStyle(
                                  color: statusColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                              Spacer(),
                              Icon(Iconsax.location, size: 14, color: Color(0xFF6B7280)),
                              SizedBox(width: 4),
                              Text(
                                "Within 5km",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF6B7280),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Request Details
              Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Requester Info
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Color(0xFFF9FAFB),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          _buildInfoRow(
                            Iconsax.profile_circle,
                            "Requester",
                            req['user_name'] ?? 'Anonymous',
                          ),
                          _buildInfoRow(
                            Iconsax.call,
                            "Contact Number",
                            req['user_no'] ?? 'Not provided',
                            valueColor: Color(0xFF3B82F6),
                          ),
                          _buildInfoRow(
                            Iconsax.clock,
                            "Request Time",
                            DateFormat('MMM dd, hh:mm a').format(DateTime.now()),
                          ),
                          _buildInfoRow(
                            Iconsax.location,
                            "Location",
                            "${req['user_latitude'] ?? 'N/A'}, ${req['user_longitude'] ?? 'N/A'}",
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 16),

                    // Action Button
                    if (!isCompleted)
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: isAccepted ? null : () => acceptRequest(req['id']),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isAccepted ? Colors.grey[200] : Color(0xFFDC2626),
                            foregroundColor: isAccepted ? Colors.grey[600] : Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                isAccepted ? Iconsax.tick_circle : Iconsax.heart_add,
                                size: 20,
                              ),
                              SizedBox(width: 10),
                              Text(
                                isAccepted ? "REQUEST ACCEPTED" : "ACCEPT & DONATE BLOOD",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                    if (isAccepted)
                      Container(
                        margin: EdgeInsets.only(top: 12),
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.green.shade100),
                        ),
                        child: Row(
                          children: [
                            Icon(Iconsax.info_circle, color: Colors.green.shade600, size: 18),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                "Please contact the requester and proceed to donation center",
                                style: TextStyle(
                                  color: Colors.green.shade700,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                    if (isCompleted)
                      Container(
                        margin: EdgeInsets.only(top: 12),
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Color(0xFFEFF6FF),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Color(0xFFBFDBFE)),
                        ),
                        child: Row(
                          children: [
                            Icon(Iconsax.tick_circle, color: Color(0xFF3B82F6), size: 18),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                "Thank you for saving a life! This donation is completed.",
                                style: TextStyle(
                                  color: Color(0xFF1D4ED8),
                                  fontSize: 13,
                                ),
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
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      SizedBox(width: 12),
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
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: Color(0xFFFEE2E2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Iconsax.heart_slash,
                size: 70,
                color: Color(0xFFDC2626).withOpacity(0.5),
              ),
            ),
            SizedBox(height: 24),
            Text(
              "No Blood Requests Nearby",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            SizedBox(height: 12),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                _selectedFilter == 'All'
                    ? "There are currently no active blood donation requests within your 5km radius. Check back later to save lives!"
                    : "No ${_selectedFilter.toLowerCase()} requests found. You're all caught up!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF6B7280),
                  fontSize: 15,
                ),
              ),
            ),
            SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: fetchBloodRequests,
              icon: Icon(Iconsax.refresh, size: 20),
              label: Text("Refresh Requests"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFDC2626),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}