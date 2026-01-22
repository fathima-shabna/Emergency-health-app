// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:vitasafe/reg_api.dart'; // contains baseurl

// class BloodDonationHistoryPage extends StatefulWidget {
//   final int volunteerId;

//   const BloodDonationHistoryPage({super.key, required this.volunteerId});

//   @override
//   State<BloodDonationHistoryPage> createState() =>
//       _BloodDonationHistoryPageState();
// }

// class _BloodDonationHistoryPageState extends State<BloodDonationHistoryPage> {
//   List<dynamic> history = [];
//   bool isLoading = true;

//   final Dio dio = Dio();

//   @override
//   void initState() {
//     super.initState();
//     fetchHistory();
//   }

//   /// 🔹 Fetch accepted requests
//   Future<void> fetchHistory() async {
//     try {
//       final response =
//           await dio.get("$baseurl/history/${widget.volunteerId}");

//       if (response.statusCode == 200) {
//         setState(() {
//           history = response.data;
//           isLoading = false;
//         });
//       }
//     } catch (e) {
//       debugPrint("History fetch error: $e");
//       setState(() => isLoading = false);
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Failed to fetch history")),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Accepted Blood Requests History"),
//         backgroundColor: Colors.redAccent,
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : history.isEmpty
//               ? const Center(
//                   child: Text(
//                     "No accepted blood requests yet.",
//                     style: TextStyle(fontSize: 16),
//                   ),
//                 )
//               : ListView.builder(
//                   padding: const EdgeInsets.all(12),
//                   itemCount: history.length,
//                   itemBuilder: (context, index) {
//                     final req = history[index];

//                     return Card(
//                       elevation: 4,
//                       margin: const EdgeInsets.only(bottom: 12),
//                       child: ListTile(
//                         leading: CircleAvatar(
//                           backgroundColor: Colors.redAccent.shade100,
//                           child: const Icon(
//                             Icons.bloodtype,
//                             color: Colors.white,
//                           ),
//                         ),
//                         title: Text(
//                           "Blood Group: ${req['Bloodgroup']}",
//                           style: const TextStyle(
//                               fontWeight: FontWeight.bold),
//                         ),
//                         subtitle: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             const SizedBox(height: 4),
//                             Text("Status: ${req['status']}"),
//                             Text("User: ${req['user_name']}"),
//                             Text("Contact: ${req['user_no']}"),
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
import 'package:url_launcher/url_launcher.dart';
import 'package:vitasafe/reg_api.dart';
import 'package:intl/intl.dart';

class BloodDonationHistoryPage extends StatefulWidget {
  final int volunteerId;

  const BloodDonationHistoryPage({super.key, required this.volunteerId});

  @override
  State<BloodDonationHistoryPage> createState() =>
      _BloodDonationHistoryPageState();
}

class _BloodDonationHistoryPageState extends State<BloodDonationHistoryPage> {
  List<dynamic> history = [];
  bool isLoading = true;
  bool _isRefreshing = false;
  String _filterStatus = 'All';
  String _sortBy = 'date';

  final Dio dio = Dio();

  @override
  void initState() {
    super.initState();
    fetchHistory();
  }

  Future<void> fetchHistory() async {
    try {
      setState(() => _isRefreshing = true);
      
      final response =
          await dio.get("$baseurl/history/${widget.volunteerId}");

      if (response.statusCode == 200) {
        List<dynamic> fetchedHistory = response.data;
        
        // Add formatted date if available
        for (var item in fetchedHistory) {
          if (item['date'] != null || item['created_at'] != null) {
            final dateString = item['date'] ?? item['created_at'];
            item['formattedDate'] = _formatDate(dateString);
          }
        }
        
        // Sort history
        fetchedHistory.sort((a, b) {
          if (_sortBy == 'date') {
            final dateA = DateTime.tryParse(a['date'] ?? a['created_at'] ?? '');
            final dateB = DateTime.tryParse(b['date'] ?? b['created_at'] ?? '');
            if (dateA == null || dateB == null) return 0;
            return dateB.compareTo(dateA); // Newest first
          } else if (_sortBy == 'status') {
            return (a['status'] ?? '').compareTo(b['status'] ?? '');
          }
          return 0;
        });

        setState(() {
          history = fetchedHistory;
          isLoading = false;
          _isRefreshing = false;
        });
      }
    } catch (e) {
      debugPrint("History fetch error: $e");
      setState(() {
        isLoading = false;
        _isRefreshing = false;
      });
      _showErrorSnackBar('Failed to load donation history');
    }
  }

  List get filteredHistory {
    if (_filterStatus == 'All') return history;
    return history.where((item) => item['status'] == _filterStatus).toList();
  }

  String _formatDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return 'Date not available';
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('MMM dd, yyyy • hh:mm a').format(date);
    } catch (e) {
      return dateString;
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
      case 'accepted':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'cancelled':
      case 'rejected':
        return Colors.red;
      case 'in progress':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
      case 'accepted':
        return Icons.check_circle;
      case 'pending':
        return Icons.pending;
      case 'cancelled':
      case 'rejected':
        return Icons.cancel;
      case 'in progress':
        return Icons.autorenew;
      default:
        return Icons.info;
    }
  }

  Widget _buildDonationCard(Map<String, dynamic> donation) {
    final bloodGroup = donation['Bloodgroup'] ?? 'Unknown';
    final status = donation['status'] ?? 'Unknown';
    final userName = donation['user_name'] ?? 'Anonymous';
    final userContact = donation['user_no']?.toString() ?? 'Not provided';
    final date = donation['formattedDate'] ?? 'Date not available';
    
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
              Colors.red.withOpacity(0.05),
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with blood group and status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.red.withOpacity(0.3)),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.bloodtype,
                          color: Colors.red,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          bloodGroup,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor(status).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _getStatusIcon(status),
                          size: 14,
                          color: _getStatusColor(status),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          status,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: _getStatusColor(status),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 20),
              
              // Date and time
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 16,
                    color: Colors.grey[600],
                  ),
                  const SizedBox(width: 8),
                  Text(
                    date,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // User Information
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Text(
                      'Recipient Information',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 12),
                    
                    _buildDetailRow(
                      icon: Icons.person,
                      title: 'Name',
                      value: userName,
                    ),
                    
                    const SizedBox(height: 8),
                    
                    _buildDetailRow(
                      icon: Icons.phone,
                      title: 'Contact',
                      value: userContact,
                    ),
                    
                    // Location if available
                    if (donation['user_latitude'] != null && donation['user_longitude'] != null)
                      Column(
                        children: [
                          const SizedBox(height: 8),
                          _buildDetailRow(
                            icon: Icons.location_on,
                            title: 'Location',
                            value: 'Coordinates available',
                          ),
                        ],
                      ),
                    
                    // Additional notes if available
                    if (donation['notes'] != null)
                      Column(
                        children: [
                          const SizedBox(height: 12),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.note,
                                size: 16,
                                color: Colors.grey[600],
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Notes',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      donation['notes'].toString(),
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        // Call recipient
                        _makePhoneCall(userContact);
                      },
                      icon: const Icon(Icons.call, size: 18),
                      label: const Text('Call Recipient'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        side: const BorderSide(color: Colors.green),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        // View location on map
                        if (donation['user_latitude'] != null && donation['user_longitude'] != null) {
                          _viewLocationOnMap(
                            double.parse(donation['user_latitude'].toString()),
                            double.parse(donation['user_longitude'].toString()),
                          );
                        }
                      },
                      icon: const Icon(Icons.map, size: 18),
                      label: const Text('View Location'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        side: const BorderSide(color: Colors.blue),
                      ),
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
          size: 16,
          color: Colors.grey[600],
        ),
        const SizedBox(width: 8),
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
                  fontSize: 14,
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 100,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    Container(
                      width: 80,
                      height: 28,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  width: 150,
                  height: 16,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  height: 100,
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

  // void _callRecipient(String phoneNumber) {
  //   // In a real app, this would launch the phone dialer
  //   _showSnackBar('This would call recipient: $phoneNumber');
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

  Future<void> _viewLocationOnMap(double lat, double lng) async {
    final String googleMapsUrl = 'https://www.google.com/maps/search/?api=1&query=$lat,$lng';
    final String appleMapsUrl = 'https://maps.apple.com/?q=$lat,$lng';
    
    try {
      // Try Google Maps first
      if (await launchUrl(
        Uri.parse(googleMapsUrl),
        mode: LaunchMode.externalApplication,
      )) {
        return;
      }
      
      // Fallback to Apple Maps
      if (await launchUrl(
        Uri.parse(appleMapsUrl),
        mode: LaunchMode.externalApplication,
      )) {
        return;
      }
      
      // If both fail, show error
      _showErrorSnackBar('Unable to open maps. Please check your device settings.');
    } catch (e) {
      debugPrint('Error launching map: $e');
      _showErrorSnackBar('Failed to open map');
    }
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
          'Donation History',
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
            onPressed: fetchHistory,
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter and Sort Bar
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Column(
              children: [
                // Status Filter
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip('All', Icons.all_inclusive),
                      _buildFilterChip('Completed', Icons.check_circle),
                      _buildFilterChip('Pending', Icons.pending),
                      _buildFilterChip('Cancelled', Icons.cancel),
                    ],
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
                                value: 'date',
                                child: Row(
                                  children: [
                                    const Icon(Icons.calendar_today, size: 16),
                                    const SizedBox(width: 6),
                                    const Text('Date'),
                                  ],
                                ),
                              ),
                              DropdownMenuItem(
                                value: 'status',
                                child: Row(
                                  children: [
                                    const Icon(Icons.sort, size: 16),
                                    const SizedBox(width: 6),
                                    const Text('Status'),
                                  ],
                                ),
                              ),
                            ],
                            onChanged: (String? newValue) {
                              if (newValue != null) {
                                setState(() => _sortBy = newValue);
                                fetchHistory();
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
          
          // Statistics
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.bloodtype,
                      color: Colors.red,
                      size: 18,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Donation History',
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
                    '${filteredHistory.length} donations',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.red,
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // History List
          Expanded(
            child: isLoading
                ? _buildLoadingSkeleton()
                : filteredHistory.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.bloodtype_outlined,
                              size: 80,
                              color: Colors.grey[300],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              _filterStatus == 'All'
                                  ? 'No donation history yet'
                                  : 'No $_filterStatus donations',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Your accepted blood donation requests will appear here',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[500],
                              ),
                            ),
                            const SizedBox(height: 20),
                            ElevatedButton.icon(
                              onPressed: fetchHistory,
                              icon: const Icon(Icons.refresh),
                              label: const Text('Refresh'),
                            ),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: fetchHistory,
                        color: Colors.red,
                        child: ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: filteredHistory.length,
                          itemBuilder: (context, index) {
                            return _buildDonationCard(filteredHistory[index]);
                          },
                        ),
                      ),
          ),
          
          // Information Footer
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
                        'Thank You for Your Donations!',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                          color: Colors.red,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Each donation can save up to 3 lives. Your contribution makes a difference.',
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

  Widget _buildFilterChip(String status, IconData icon) {
    final isSelected = _filterStatus == status;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: isSelected ? Colors.white : Colors.grey[700],
            ),
            const SizedBox(width: 6),
            Text(status),
          ],
        ),
        selected: isSelected,
        onSelected: (selected) {
          setState(() => _filterStatus = selected ? status : 'All');
        },
        selectedColor: Colors.red,
        checkmarkColor: Colors.white,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Colors.grey[700],
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: isSelected ? Colors.red : Colors.grey[300]!,
          ),
        ),
      ),
    );
  }
}