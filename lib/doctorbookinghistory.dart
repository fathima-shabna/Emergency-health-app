// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:vitasafe/login_api.dart';
// import 'package:vitasafe/reg_api.dart';
// import 'package:vitasafe/review.dart';

// class DoctorBookingHistoryPage extends StatefulWidget {
// // USER LOGIN ID

//   const DoctorBookingHistoryPage({super.key});

//   @override
//   State<DoctorBookingHistoryPage> createState() =>
//       _DoctorBookingHistoryPageState();
// }

// class _DoctorBookingHistoryPageState extends State<DoctorBookingHistoryPage> {
//   bool isLoading = true;
//   List history = [];

//   @override
//   void initState() {
//     super.initState();
//     fetchHistory();
//   }

//   Future<void> fetchHistory() async {
//     try {
//       final response =
//           await Dio().get("$baseurl/doctor_booking_history/$lid");
//           print(response.data);

//       if (response.statusCode == 201) {
//         setState(() {
//           history = response.data;
//           isLoading = false;
//         });
//       }
//     } catch (e) {
//       print("Error fetching doctor booking history: $e");
//       setState(() => isLoading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Doctor Booking History"),
//         backgroundColor: Colors.blue,
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : history.isEmpty
//               ? const Center(
//                   child: Text(
//                     "No Booking History Found",
//                     style: TextStyle(fontSize: 17),
//                   ),
//                 )
//               : ListView.builder(
//                   itemCount: history.length,
//                   itemBuilder: (context, index) {
//                     final item = history[index];

//                     return Card(
//                       margin: const EdgeInsets.symmetric(
//                           horizontal: 12, vertical: 8),
//                       elevation: 4,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.all(15),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               item['Doctor_name'] ?? 'Unknown Doctor',
//                               style: const TextStyle(
//                                 fontSize: 18,
//                                 color: Colors.blue,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             const SizedBox(height: 5),

//                             Text("Hospital: ${item['Hosp_name']}"),
//                             Text("Date: ${item['Date']}"),
//                             Text("Time: ${item['Time']}"),
//                             Text("Token: ${item['Token']}"),
//                             Text("Status: ${item['Status']}"),

//                             const SizedBox(height: 8),

//                             ElevatedButton(
//   onPressed: () {
//     print(item['Hosp_id'].runtimeType);
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => ReviewPage(
//           hospitalId: item['Hosp_id'],
//           hospitalName: item['Hosp_name'],
//         ),
//       ),
//     );
//   },
//   child: const Text("Give Review"),
// )


//                             // Row(
//                             //   mainAxisAlignment: MainAxisAlignment.end,
//                             //   children: [
//                             //     Icon(Icons.local_hospital,
//                             //         color: Colors.redAccent),
//                             //     Text("  Hospital ID: ${item['Hosp_id']}"),
//                             //   ],
//                             // ),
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
import 'package:vitasafe/login_api.dart';
import 'package:vitasafe/reg_api.dart';
import 'package:vitasafe/review.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';

class DoctorBookingHistoryPage extends StatefulWidget {
  const DoctorBookingHistoryPage({super.key});

  @override
  State<DoctorBookingHistoryPage> createState() =>
      _DoctorBookingHistoryPageState();
}

class _DoctorBookingHistoryPageState extends State<DoctorBookingHistoryPage> {
  bool isLoading = true;
  bool _isRefreshing = false;
  List history = [];
  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Upcoming', 'Completed', 'Cancelled'];

  @override
  void initState() {
    super.initState();
    fetchHistory();
  }

  Future<void> fetchHistory() async {
    setState(() => _isRefreshing = true);
    
    try {
      final response = await Dio().get("$baseurl/doctor_booking_history/$lid");
      print(response.data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        setState(() {
          history = response.data;
          isLoading = false;
          _isRefreshing = false;
        });
      }
    } catch (e) {
      print("Error fetching doctor booking history: $e");
      setState(() {
        isLoading = false;
        _isRefreshing = false;
      });
    }
  }

  Color _getStatusColor(String? status) {
    if (status == null) return Color(0xFF6B7280);
    
    switch (status.toLowerCase()) {
      case 'confirmed':
      case 'completed':
        return Color(0xFF10B981);
      case 'pending':
      case 'upcoming':
        return Color(0xFFF59E0B);
      case 'cancelled':
        return Color(0xFFEF4444);
      default:
        return Color(0xFF6B7280);
    }
  }

  IconData _getStatusIcon(String? status) {
    if (status == null) return Iconsax.clock;
    
    switch (status.toLowerCase()) {
      case 'confirmed':
      case 'completed':
        return Iconsax.tick_circle;
      case 'pending':
      case 'upcoming':
        return Iconsax.clock;
      case 'cancelled':
        return Iconsax.close_circle;
      default:
        return Iconsax.clock;
    }
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('MMM dd, yyyy').format(date);
    } catch (e) {
      return dateString;
    }
  }

  String _formatTime(String? time) {
    if (time == null) return 'Not specified';
    try {
      return time;
    } catch (e) {
      return time;
    }
  }

  List<dynamic> get _filteredHistory {
    if (_selectedFilter == 'All') return history;
    
    return history.where((item) {
      final status = item['Status']?.toString().toLowerCase() ?? '';
      
      switch (_selectedFilter) {
        case 'Upcoming':
          return status.contains('pending') || 
                 status.contains('confirmed') ||
                 status.contains('upcoming');
        case 'Completed':
          return status.contains('completed');
        case 'Cancelled':
          return status.contains('cancelled');
        default:
          return true;
      }
    }).toList();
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
              Color(0xFF0EA5E9).withOpacity(0.05),
              Color(0xFF3B82F6).withOpacity(0.02),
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
                      icon: Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF0EA5E9)),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Appointment History",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "Your doctor consultations",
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
                        "${_filteredHistory.length}",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0EA5E9),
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
                            color: isSelected ? Color(0xFF0EA5E9) : Color(0xFFF3F4F6),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isSelected ? Color(0xFF0EA5E9) : Color(0xFFE5E7EB),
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
                                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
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
                  onRefresh: fetchHistory,
                  color: Color(0xFF0EA5E9),
                  child: isLoading
                      ? _buildLoadingState()
                      : _filteredHistory.isEmpty
                          ? _buildEmptyState()
                          : ListView.builder(
                              padding: EdgeInsets.all(20),
                              itemCount: _filteredHistory.length,
                              itemBuilder: (context, index) {
                                final item = _filteredHistory[index];
                                return _buildAppointmentCard(item, index);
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

  Widget _buildAppointmentCard(Map<String, dynamic> item, int index) {
    final status = item['Status'] ?? 'Pending';
    final statusColor = _getStatusColor(status);
    final isUpcoming = status.toLowerCase().contains('pending') || 
                       status.toLowerCase().contains('confirmed') ||
                       status.toLowerCase().contains('upcoming');
    final isCompleted = status.toLowerCase().contains('completed');
    final isCancelled = status.toLowerCase().contains('cancelled');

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
              // Status Header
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
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        _getStatusIcon(status),
                        color: statusColor,
                        size: 20,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            status.toUpperCase(),
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: statusColor,
                            ),
                          ),
                          Text(
                            _formatDate(item['Date'] ?? ''),
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF6B7280),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        "Token #${item['Token'] ?? 'N/A'}",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF0EA5E9),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Appointment Details
              Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Doctor Information
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Color(0xFFE0F2FE),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Iconsax.profile_circle,
                            size: 30,
                            color: Color(0xFF0EA5E9),
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Dr. ${item['Doctor_name'] ?? 'Unknown Doctor'}",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1F2937),
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                item['Hosp_name'] ?? 'Hospital not specified',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF6B7280),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 16),

                    // Appointment Details Grid
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Color(0xFFF9FAFB),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          _buildDetailRow(
                            icon: Iconsax.calendar_1,
                            label: 'Date',
                            value: _formatDate(item['Date'] ?? ''),
                          ),
                          SizedBox(height: 8),
                          _buildDetailRow(
                            icon: Iconsax.clock,
                            label: 'Time',
                            value: _formatTime(item['Time']),
                          ),
                          SizedBox(height: 8),
                          _buildDetailRow(
                            icon: Iconsax.building,
                            label: 'Hospital ID',
                            value: item['Hosp_id']?.toString() ?? 'N/A',
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 16),

                    // Action Buttons
                    Row(
                      children: [
                        if (isCompleted)
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                print(item['Hosp_id']?.runtimeType);
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ReviewPage(
                                      hospitalId: item['Hosp_id'],
                                      hospitalName: item['Hosp_name'],
                                    ),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF10B981),
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Iconsax.star, size: 16),
                                  SizedBox(width: 6),
                                  Text("Give Review"),
                                ],
                              ),
                            ),
                          ),
                        
                        // if (isUpcoming) ...[
                        //   Expanded(
                        //     child: OutlinedButton(
                        //       onPressed: () {
                        //         // View details action
                        //       },
                        //       style: OutlinedButton.styleFrom(
                        //         foregroundColor: Color(0xFF0EA5E9),
                        //         side: BorderSide(color: Color(0xFF0EA5E9)),
                        //         padding: EdgeInsets.symmetric(vertical: 12),
                        //         shape: RoundedRectangleBorder(
                        //           borderRadius: BorderRadius.circular(10),
                        //         ),
                        //       ),
                        //       child: Row(
                        //         mainAxisAlignment: MainAxisAlignment.center,
                        //         children: [
                        //           Icon(Iconsax.document_text, size: 16),
                        //           SizedBox(width: 6),
                        //           Text("View Details"),
                        //         ],
                        //       ),
                        //     ),
                        //   ),
                        //   SizedBox(width: 12),
                        //   Expanded(
                        //     child: OutlinedButton(
                        //       onPressed: () {
                        //         // Cancel appointment action
                        //       },
                        //       style: OutlinedButton.styleFrom(
                        //         foregroundColor: Color(0xFFEF4444),
                        //         side: BorderSide(color: Color(0xFFEF4444)),
                        //         padding: EdgeInsets.symmetric(vertical: 12),
                        //         shape: RoundedRectangleBorder(
                        //           borderRadius: BorderRadius.circular(10),
                        //         ),
                        //       ),
                        //       child: Row(
                        //         mainAxisAlignment: MainAxisAlignment.center,
                        //         children: [
                        //           Icon(Iconsax.close_circle, size: 16),
                        //           SizedBox(width: 6),
                        //           Text("Cancel"),
                        //         ],
                        //       ),
                        //     ),
                        //   ),
                        // ],
                        
                        if (isCancelled)
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                // Rebook appointment
                              },
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Color(0xFF0EA5E9),
                                side: BorderSide(color: Color(0xFF0EA5E9)),
                                padding: EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Iconsax.refresh, size: 16),
                                  SizedBox(width: 6),
                                  Text("Rebook"),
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
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Color(0xFF6B7280)),
        SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF6B7280),
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1F2937),
          ),
        ),
      ],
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
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(10),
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
                color: Color(0xFFF3F4F6),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Iconsax.calendar,
                size: 70,
                color: Color(0xFF9CA3AF),
              ),
            ),
            SizedBox(height: 24),
            Text(
              _selectedFilter == 'All'
                  ? "No Appointments Yet"
                  : "No ${_selectedFilter} Appointments",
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
                    ? "You haven't booked any doctor appointments yet. Book your first consultation to get started!"
                    : "You don't have any ${_selectedFilter.toLowerCase()} appointments.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF6B7280),
                  fontSize: 15,
                ),
              ),
            ),
            SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                // Navigate to doctor booking page
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF0EA5E9),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Iconsax.add, size: 20),
                  SizedBox(width: 8),
                  Text("Book Appointment"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}