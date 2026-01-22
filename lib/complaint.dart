// import 'package:flutter/material.dart';
// import 'package:vitasafe/login_api.dart';
// import 'package:vitasafe/reg_api.dart';

// class ComplaintPage extends StatefulWidget {


//   const ComplaintPage({super.key});

//   @override
//   State<ComplaintPage> createState() => _ComplaintPageState();
// }

// class _ComplaintPageState extends State<ComplaintPage> {
//   final TextEditingController complaintController = TextEditingController();


//   List complaints = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     loadComplaints();
//   }

//   /// --------------------------- GET COMPLAINTS ---------------------------
//   Future<void> loadComplaints() async {
//     try {
//       final response = await dio.get("$baseurl/complaints/$lid");

//       if (response.statusCode == 200) {
//         setState(() {
//           complaints = response.data;
//           isLoading = false;
//         });
//       }
//     } catch (e) {
//       print("GET Error: $e");
//       setState(() => isLoading = false);
//     }
//   }

//   /// --------------------------- POST COMPLAINT ---------------------------
//   Future<void> submitComplaint() async {
//     String complaintText = complaintController.text.trim();

//     if (complaintText.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Complaint cannot be empty")),
//       );
//       return;
//     }

//     try {
//       final response = await dio.post(
//         "$baseurl/complaints/$lid",
//         data: {"Complaint": complaintText},
//       );

//       if (response.statusCode == 200) {
//         complaintController.clear();
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Complaint submitted successfully")),
//         );
//         loadComplaints(); // refresh list
//       }
//     } catch (e) {
//       print("POST Error: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Failed to submit complaint")),
//       );
//     }
//   }

//   /// --------------------------- UI ---------------------------
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Complaint Page"),
//         centerTitle: true,
//         backgroundColor: Color.fromARGB(255, 175, 156, 148),
//       ),

//       body: Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
              
//               /// ----------- Complaint Input ------------
//               TextFormField(
//                 controller: complaintController,
//                 maxLines: 3,
//                 decoration: InputDecoration(
//                   labelText: 'Enter your complaint',
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 20),

//               /// ----------- Submit Button ------------
//               Center(
//                 child: ElevatedButton(
//                   onPressed: submitComplaint,
//                   child: const Text("SUBMIT"),
//                 ),
//               ),
//               const SizedBox(height: 20),

//               /// ----------- Previous Complaints Title ------------
//               const Text(
//                 "Previous Complaints",
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 10),

//               /// ----------- Complaints List ------------
//               isLoading
//                   ? const Center(child: CircularProgressIndicator())
//                   : complaints.isEmpty
//                       ? const Center(child: Text("No complaints found"))
//                       : ListView.builder(
//                           shrinkWrap: true, // important for scrolling inside column
//                           physics: const NeverScrollableScrollPhysics(),
//                           itemCount: complaints.length,
//                           itemBuilder: (context, index) {
//                             final c = complaints[index];

//                             return Card(
//                               child: ListTile(
//                                 title: Text(c["Complaint"]),
//                                 subtitle: Text(
//                                   "Reply: ${c["Reply"] ?? "Pending"}",
//                                 ),
//                                 trailing: Text(c["Date"] ?? ""),
//                               ),
//                             );
//                           },
//                         ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:vitasafe/login_api.dart';
import 'package:vitasafe/reg_api.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';

class ComplaintPage extends StatefulWidget {
  const ComplaintPage({super.key});

  @override
  State<ComplaintPage> createState() => _ComplaintPageState();
}

class _ComplaintPageState extends State<ComplaintPage> {
  final TextEditingController complaintController = TextEditingController();
  List complaints = [];
  bool isLoading = true;
  bool _isSubmitting = false;
  bool _isRefreshing = false;
  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Pending', 'Resolved'];

  @override
  void initState() {
    super.initState();
    loadComplaints();
  }

  /// --------------------------- GET COMPLAINTS ---------------------------
  Future<void> loadComplaints() async {
    setState(() => _isRefreshing = true);
    
    try {
      final response = await dio.get("$baseurl/complaints/$lid");

      if (response.statusCode == 200) {
        setState(() {
          complaints = response.data;
          isLoading = false;
          _isRefreshing = false;
        });
      }
    } catch (e) {
      print("GET Error: $e");
      setState(() {
        isLoading = false;
        _isRefreshing = false;
      });
    }
  }

  /// --------------------------- POST COMPLAINT ---------------------------
  Future<void> submitComplaint() async {
    String complaintText = complaintController.text.trim();

    if (complaintText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please enter your complaint"),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final response = await dio.post(
        "$baseurl/complaints/$lid",
        data: {"Complaint": complaintText},
      );

      if (response.statusCode == 200) {
        complaintController.clear();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Iconsax.tick_circle, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text("✅ Complaint submitted successfully!"),
              ],
            ),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
        await loadComplaints(); // refresh list
      }
    } catch (e) {
      print("POST Error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Iconsax.close_circle, color: Colors.white, size: 20),
              SizedBox(width: 8),
              Text("❌ Failed to submit complaint"),
            ],
          ),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    } finally {
      setState(() => _isSubmitting = false);
    }
  }

  Color _getStatusColor(String? reply) {
    if (reply == null || reply.isEmpty || reply.toLowerCase() == 'pending') {
      return Color(0xFFF59E0B); // Orange for pending
    }
    return Color(0xFF10B981); // Green for resolved
  }

  String _getStatusText(String? reply) {
    if (reply == null || reply.isEmpty || reply.toLowerCase() == 'pending') {
      return 'Pending Review';
    }
    return 'Resolved';
  }

  IconData _getStatusIcon(String? reply) {
    if (reply == null || reply.isEmpty || reply.toLowerCase() == 'pending') {
      return Iconsax.clock;
    }
    return Iconsax.tick_circle;
  }

  List<dynamic> get _filteredComplaints {
    if (_selectedFilter == 'All') return complaints;
    return complaints.where((complaint) {
      final reply = complaint['Reply']?.toString().toLowerCase();
      final isResolved = reply != null && 
          reply.isNotEmpty && 
          reply != 'pending';
      
      return _selectedFilter == 'Resolved' ? isResolved : !isResolved;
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
              Color(0xFF6B7280).withOpacity(0.05),
              Color(0xFF9CA3AF).withOpacity(0.02),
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
                      icon: Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF6B7280)),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Complaints & Feedback",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "Share your concerns with us",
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
                        "${_filteredComplaints.length}",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF6B7280),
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
                            color: isSelected ? Color(0xFF6B7280) : Color(0xFFF3F4F6),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isSelected ? Color(0xFF6B7280) : Color(0xFFE5E7EB),
                            ),
                          ),
                          child: Text(
                            filter,
                            style: TextStyle(
                              color: isSelected ? Colors.white : Color(0xFF6B7280),
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),

              Expanded(
                child: RefreshIndicator(
                  onRefresh: loadComplaints,
                  color: Color(0xFF6B7280),
                  child: SingleChildScrollView(
                    physics: AlwaysScrollableScrollPhysics(),
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        children: [
                          // New Complaint Card
                          Card(
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                              side: BorderSide(color: Colors.grey[200]!),
                            ),
                            child: Container(
                              padding: EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(Iconsax.edit_2, color: Color(0xFF6B7280), size: 24),
                                      SizedBox(width: 12),
                                      Text(
                                        "Submit New Complaint",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF1F2937),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 16),
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(color: Colors.grey[200]!),
                                    ),
                                    child: TextFormField(
                                      controller: complaintController,
                                      maxLines: 4,
                                      decoration: InputDecoration(
                                        hintText: "Describe your issue, concern, or feedback...",
                                        hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
                                        border: InputBorder.none,
                                        contentPadding: EdgeInsets.all(16),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    "Be specific about your issue for faster resolution",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF6B7280),
                                    ),
                                  ),
                                  SizedBox(height: 20),
                                  SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton(
                                      onPressed: _isSubmitting ? null : submitComplaint,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Color(0xFF6B7280),
                                        foregroundColor: Colors.white,
                                        padding: EdgeInsets.symmetric(vertical: 16),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        elevation: 0,
                                      ),
                                      child: _isSubmitting
                                          ? SizedBox(
                                              width: 24,
                                              height: 24,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                              ),
                                            )
                                          : Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Icon(Iconsax.send_2, size: 20),
                                                SizedBox(width: 8),
                                                Text(
                                                  "SUBMIT COMPLAINT",
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ],
                                            ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          SizedBox(height: 24),

                          // Previous Complaints
                          Row(
                            children: [
                              Icon(Iconsax.document_text, color: Color(0xFF6B7280), size: 24),
                              SizedBox(width: 12),
                              Text(
                                "Previous Complaints",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1F2937),
                                ),
                              ),
                              Spacer(),
                              if (_isRefreshing)
                                SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Color(0xFF6B7280),
                                  ),
                                ),
                            ],
                          ),

                          SizedBox(height: 16),

                          isLoading
                              ? _buildLoadingState()
                              : _filteredComplaints.isEmpty
                                  ? _buildEmptyState()
                                  : Column(
                                      children: [
                                        ..._filteredComplaints.map((complaint) {
                                          return _buildComplaintCard(complaint);
                                        }).toList(),
                                      ],
                                    ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildComplaintCard(Map<String, dynamic> complaint) {
    final statusColor = _getStatusColor(complaint['Reply']);
    final statusText = _getStatusText(complaint['Reply']);
    final isResolved = statusText == 'Resolved';
    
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
              // Header with status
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
                        _getStatusIcon(complaint['Reply']),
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
                            statusText,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: statusColor,
                            ),
                          ),
                          Text(
                            complaint['Date'] ?? 'No date',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF6B7280),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Complaint content
              Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Your Complaint",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                    SizedBox(height: 8),
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Color(0xFFF9FAFB),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        complaint["Complaint"] ?? 'No complaint text',
                        style: TextStyle(
                          color: Color(0xFF1F2937),
                          fontSize: 15,
                        ),
                      ),
                    ),

                    SizedBox(height: 16),

                    // Admin Reply
                    if (isResolved)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Admin Response",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF6B7280),
                            ),
                          ),
                          SizedBox(height: 8),
                          Container(
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Color(0xFFD1FAE5),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Iconsax.message_text, size: 16, color: Color(0xFF10B981)),
                                SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    complaint["Reply"] ?? 'No reply',
                                    style: TextStyle(
                                      color: Color(0xFF065F46),
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      )
                    else
                      Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Color(0xFFFEF3C7),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Icon(Iconsax.info_circle, size: 16, color: Color(0xFFD97706)),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                "Your complaint is under review. We'll respond soon.",
                                style: TextStyle(
                                  color: Color(0xFF92400E),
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
    return Column(
      children: [
        for (int i = 0; i < 3; i++)
          Container(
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
                                width: 100,
                                height: 16,
                                decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              SizedBox(height: 8),
                              Container(
                                width: 80,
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
                    SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 40),
      child: Column(
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Color(0xFFF3F4F6),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Iconsax.document,
              size: 50,
              color: Color(0xFF9CA3AF),
            ),
          ),
          SizedBox(height: 24),
          Text(
            _selectedFilter == 'All'
                ? "No Complaints Yet"
                : "No ${_selectedFilter} Complaints",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          SizedBox(height: 8),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              _selectedFilter == 'All'
                  ? "You haven't submitted any complaints yet. Share your feedback to help us improve."
                  : "You don't have any ${_selectedFilter.toLowerCase()} complaints.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF6B7280),
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}