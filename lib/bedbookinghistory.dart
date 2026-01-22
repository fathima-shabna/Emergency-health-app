// import 'package:flutter/material.dart';
// import 'package:vitasafe/login_api.dart';
// import 'package:vitasafe/reg_api.dart'; // contains dio & lid

// class BedBookingHistoryPage extends StatefulWidget {
//   const BedBookingHistoryPage({super.key});

//   @override
//   State<BedBookingHistoryPage> createState() => _BedBookingHistoryPageState();
// }

// class _BedBookingHistoryPageState extends State<BedBookingHistoryPage> {

//   Future<List<dynamic>> fetchBedBookingHistory() async {
//     try {
//       final response = await dio.get('$baseurl/bedbooking_history/$lid');
//       print(response.data);
//       if (response.statusCode == 200) {
//         return response.data as List;
//       } else {
//         throw Exception('Failed to load booking history');
//       }
//     } catch (e) {
//       debugPrint("Error fetching booking history: $e");
//       throw Exception("Error fetching history");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Bed Booking History"),
//         backgroundColor: Colors.redAccent,
//       ),

//       body: FutureBuilder<List<dynamic>>(
//         future: fetchBedBookingHistory(),
//         builder: (context, snapshot) {

//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           if (snapshot.hasError) {
//             return const Center(
//               child: Text("Error loading history"),
//             );
//           }

//           if (!snapshot.hasData || snapshot.data!.isEmpty) {
//             return const Center(
//               child: Text(
//                 "No booking history found.",
//                 style: TextStyle(fontSize: 16),
//               ),
//             );
//           }

//           final historyList = snapshot.data!;

//           return ListView.builder(
//             padding: const EdgeInsets.all(12),
//             itemCount: historyList.length,
//             itemBuilder: (context, index) {
//               final item = historyList[index];

//               return Card(
//                 elevation: 3,
//                 margin: const EdgeInsets.symmetric(vertical: 8),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         item['hospital_name'] ?? "Unknown Hospital",
//                         style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.blueAccent,
//                         ),
//                       ),
//                       const SizedBox(height: 8),

//                       Text("Ward: ${item['ward']}",
//                           style: const TextStyle(fontSize: 15)),

//                       Text("Date: ${item['date']}",
//                           style: const TextStyle(fontSize: 15)),

//                       Text(
//                         "Status: ${item['Status']}",
//                         style: TextStyle(
//                           fontSize: 15,
//                           fontWeight: FontWeight.bold,
//                           color: item['Status'] == 'Confirmed'
//                               ? Colors.green
//                               : Colors.red,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:vitasafe/login_api.dart';
import 'package:vitasafe/reg_api.dart'; // contains dio & lid
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';

class BedBookingHistoryPage extends StatefulWidget {
  const BedBookingHistoryPage({super.key});

  @override
  State<BedBookingHistoryPage> createState() => _BedBookingHistoryPageState();
}

class _BedBookingHistoryPageState extends State<BedBookingHistoryPage> {
  bool _isLoading = true;
  bool _isRefreshing = false;
  List<dynamic> _historyList = [];
  String _selectedFilter = 'All';

  final List<String> _filters = ['All', 'Confirmed', 'Pending', 'Cancelled'];

  Future<void> fetchBedBookingHistory() async {
    try {
      final response = await dio.get('$baseurl/bedbooking_history/$lid');
      if (response.statusCode == 200) {
        setState(() {
          _historyList = response.data as List;
          _isLoading = false;
          _isRefreshing = false;
        });
      } else {
        throw Exception('Failed to load booking history');
      }
    } catch (e) {
      debugPrint("Error fetching booking history: $e");
      setState(() {
        _isLoading = false;
        _isRefreshing = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchBedBookingHistory();
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('MMM dd, yyyy').format(date);
    } catch (e) {
      return dateString;
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'confirmed':
        return Color(0xFF10B981);
      case 'pending':
        return Color(0xFFF59E0B);
      case 'cancelled':
        return Color(0xFFEF4444);
      default:
        return Color(0xFF6B7280);
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'confirmed':
        return Iconsax.tick_circle;
      case 'pending':
        return Iconsax.clock;
      case 'cancelled':
        return Iconsax.close_circle;
      default:
        return Iconsax.info_circle;
    }
  }

  List<dynamic> get _filteredHistory {
    if (_selectedFilter == 'All') return _historyList;
    return _historyList
        .where((item) => item['Status']?.toLowerCase() == _selectedFilter.toLowerCase())
        .toList();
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
                            "Booking History",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "Your hospital bed reservations",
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
                        "${_filteredHistory.length} bookings",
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
                            color: isSelected ? Color(0xFF4F46E5) : Color(0xFFF3F4F6),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isSelected ? Color(0xFF4F46E5) : Color(0xFFE5E7EB),
                            ),
                          ),
                          child: Row(
                            children: [
                              if (filter != 'All')
                                Icon(
                                  _getStatusIcon(filter),
                                  size: 14,
                                  color: isSelected ? Colors.white : _getStatusColor(filter),
                                ),
                              SizedBox(width: filter != 'All' ? 6 : 0),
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
                  onRefresh: () async {
                    setState(() => _isRefreshing = true);
                    await fetchBedBookingHistory();
                  },
                  color: Color(0xFF4F46E5),
                  child: _isLoading
                      ? _buildLoadingState()
                      : _filteredHistory.isEmpty
                          ? _buildEmptyState()
                          : ListView.builder(
                              padding: EdgeInsets.all(20),
                              itemCount: _filteredHistory.length,
                              itemBuilder: (context, index) {
                                final item = _filteredHistory[index];
                                return _buildBookingCard(item, index);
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

  Widget _buildBookingCard(Map<String, dynamic> item, int index) {
    final status = item['Status'] ?? 'Pending';
    final statusColor = _getStatusColor(status);
    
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
              // Card Header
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
                            status,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: statusColor,
                            ),
                          ),
                          Text(
                            _formatDate(item['date'] ?? ''),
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
                        "Bed #${item['bed_id'] ?? 'N/A'}",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF4F46E5),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Card Body
              Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Hospital Name
                    Row(
                      children: [
                        Icon(Iconsax.building, size: 18, color: Color(0xFF6B7280)),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            item['hospital_name'] ?? 'Unknown Hospital',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 12),

                    // Details Grid
                    Container(
                      decoration: BoxDecoration(
                        color: Color(0xFFF9FAFB),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: EdgeInsets.all(12),
                      child: Column(
                        children: [
                          _buildDetailRow(
                            icon: Iconsax.category,
                            label: 'Ward',
                            value: item['ward'] ?? 'Not specified',
                          ),
                          SizedBox(height: 8),
                          _buildDetailRow(
                            icon: Iconsax.calendar_1,
                            label: 'Booking Date',
                            value: _formatDate(item['date'] ?? ''),
                          ),
                          SizedBox(height: 8),
                          // _buildDetailRow(
                          //   icon: Iconsax.document,
                          //   label: 'Reference ID',
                          //   value: item['booking_id']?.toString() ?? 'N/A',
                          //   valueColor: Color(0xFF4F46E5),
                          // ),
                        ],
                      ),
                    ),

                    SizedBox(height: 16),

                    // Actions
                    // Row(
                    //   children: [
                    //     Expanded(
                    //       child: OutlinedButton(
                    //         onPressed: () {
                    //           // View details action
                    //         },
                    //         style: OutlinedButton.styleFrom(
                    //           foregroundColor: Color(0xFF4F46E5),
                    //           side: BorderSide(color: Color(0xFF4F46E5)),
                    //           padding: EdgeInsets.symmetric(vertical: 12),
                    //           shape: RoundedRectangleBorder(
                    //             borderRadius: BorderRadius.circular(10),
                    //           ),
                    //         ),
                    //         child: Row(
                    //           mainAxisAlignment: MainAxisAlignment.center,
                    //           children: [
                    //             Icon(Iconsax.document_text, size: 16),
                    //             SizedBox(width: 6),
                    //             Text("View Details"),
                    //           ],
                    //         ),
                    //       ),
                    //     ),
                    //     SizedBox(width: 12),
                    //     if (status.toLowerCase() == 'pending')
                    //       Expanded(
                    //         child: ElevatedButton(
                    //           onPressed: () {
                    //             // Cancel booking action
                    //           },
                    //           style: ElevatedButton.styleFrom(
                    //             backgroundColor: Color(0xFFEF4444),
                    //             foregroundColor: Colors.white,
                    //             padding: EdgeInsets.symmetric(vertical: 12),
                    //             shape: RoundedRectangleBorder(
                    //               borderRadius: BorderRadius.circular(10),
                    //             ),
                    //           ),
                    //           child: Row(
                    //             mainAxisAlignment: MainAxisAlignment.center,
                    //             children: [
                    //               Icon(Iconsax.close_circle, size: 16),
                    //               SizedBox(width: 6),
                    //               Text("Cancel"),
                    //             ],
                    //           ),
                    //         ),
                    //       ),
                    //   ],
                    // ),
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
    Color? valueColor,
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
            color: valueColor ?? Color(0xFF1F2937),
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
                  Container(
                    width: double.infinity,
                    height: 20,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    height: 16,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(4),
                    ),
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
                Iconsax.reserve,
                size: 50,
                color: Color(0xFF9CA3AF),
              ),
            ),
            SizedBox(height: 24),
            Text(
              _selectedFilter == 'All'
                  ? "No Booking History"
                  : "No ${_selectedFilter} Bookings",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            SizedBox(height: 12),
            Text(
              _selectedFilter == 'All'
                  ? "You haven't booked any hospital beds yet. Book your first bed to get started!"
                  : "You don't have any ${_selectedFilter.toLowerCase()} bookings.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF6B7280),
                fontSize: 15,
              ),
            ),
            SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                // Navigate to bed booking page
              },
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
                  Icon(Iconsax.add, size: 20),
                  SizedBox(width: 8),
                  Text("Book a Bed"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}