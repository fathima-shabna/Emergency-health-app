// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:vitasafe/Doctorbook.dart';
// import 'package:vitasafe/reg_api.dart';

// class HospitalDoctorsPage extends StatefulWidget {
//   final int hospitalId;
//   final String hospitalName;

//   const HospitalDoctorsPage({
//     super.key,
//     required this.hospitalId,
//     required this.hospitalName,
//   });

//   @override
//   State<HospitalDoctorsPage> createState() => _HospitalDoctorsPageState();
// }

// class _HospitalDoctorsPageState extends State<HospitalDoctorsPage> {
//   bool isLoading = true;
//   List doctors = [];

//   @override
//   void initState() {
//     super.initState();
//     _fetchDoctors();
//   }

//   Future<void> _fetchDoctors() async {
//     try {
//       final response = await Dio().get('$baseurl/Doctor_view/${widget.hospitalId}');
//       print(response.data);
      
//       if (response.statusCode == 200 && response.data is List) {
//         setState(() {
//           doctors = response.data;
//           isLoading = false;
//         });
//       } else {
//         throw Exception("Invalid response format");
//       }
//     } catch (e) {
//       debugPrint("Doctor fetch error: $e");
//       setState(() => isLoading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Doctors - ${widget.hospitalName}"),
//         backgroundColor: Colors.redAccent,
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : doctors.isEmpty
//               ? const Center(
//                   child: Text(
//                     "No doctors found for this hospital.",
//                     style: TextStyle(fontSize: 16),
//                   ),
//                 )
//               : ListView.builder(
//                   itemCount: doctors.length,
//                   itemBuilder: (context, index) {
//                     final doc = doctors[index];
//                     return Card(
//                       margin: const EdgeInsets.all(10),
//                       elevation: 3,
//                       child: ListTile(
//                         onTap: () {
//   Navigator.push(
//     context,
//     MaterialPageRoute(
//       builder: (context) => DoctorBookingPage(
//         doctorId: doc['id'],      // adjust ID key
//         doctorName: doc['DoctorName'],   // adjust key
//         specialization: doc['Department'],
//       ),
//     ),
//   );
// },
//                         title: Text(
//                           doc['DoctorName'] ?? "Unknown Doctor",
//                           style: const TextStyle(
//                               fontWeight: FontWeight.bold,
//                               color: Colors.blueAccent),
//                         ),
//                         subtitle: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text("Specialization: ${doc['Department'] ?? 'N/A'}"),
//                             Text("Place: ${doc['Place'] ?? 'N/A'}"),
//                             Text("Phone: ${doc['contact_no'] ?? 'N/A'}"),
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
import 'package:vitasafe/Doctorbook.dart';
import 'package:vitasafe/reg_api.dart';
import 'package:iconsax/iconsax.dart';

class HospitalDoctorsPage extends StatefulWidget {
  final int hospitalId;
  final String hospitalName;

  const HospitalDoctorsPage({
    super.key,
    required this.hospitalId,
    required this.hospitalName,
  });

  @override
  State<HospitalDoctorsPage> createState() => _HospitalDoctorsPageState();
}

class _HospitalDoctorsPageState extends State<HospitalDoctorsPage> {
  bool isLoading = true;
  List doctors = [];
  bool _isRefreshing = false;
  String _selectedDepartment = 'All';
  List<String> departments = ['All'];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fetchDoctors();
  }

  Future<void> _fetchDoctors() async {
    setState(() => _isRefreshing = true);
    
    try {
      final response = await Dio().get('$baseurl/Doctor_view/${widget.hospitalId}');
      print(response.data);
      
      if (response.statusCode == 200 && response.data is List) {
        setState(() {
          doctors = response.data;
          isLoading = false;
          _isRefreshing = false;
          
          // Extract unique departments
          final uniqueDepts = doctors
              .map((doc) => doc['Department']?.toString() ?? 'General')
              .toSet()
              .toList();
          departments = ['All', ...uniqueDepts];
        });
      } else {
        throw Exception("Invalid response format");
      }
    } catch (e) {
      debugPrint("Doctor fetch error: $e");
      setState(() {
        isLoading = false;
        _isRefreshing = false;
      });
    }
  }

  List get filteredDoctors {
    var filtered = doctors;
    
    // Apply department filter
    if (_selectedDepartment != 'All') {
      filtered = filtered.where((doc) => 
          doc['Department']?.toString() == _selectedDepartment).toList();
    }
    
    // Apply search filter
    if (_searchController.text.isNotEmpty) {
      final query = _searchController.text.toLowerCase();
      filtered = filtered.where((doc) {
        final name = doc['DoctorName']?.toString().toLowerCase() ?? '';
        final dept = doc['Department']?.toString().toLowerCase() ?? '';
        final place = doc['Place']?.toString().toLowerCase() ?? '';
        return name.contains(query) || dept.contains(query) || place.contains(query);
      }).toList();
    }
    
    return filtered;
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
              Color(0xFF0EA5E9).withOpacity(0.08),
              Color(0xFF3B82F6).withOpacity(0.03),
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
                            widget.hospitalName,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "Available Doctors",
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
                        "${filteredDoctors.length} doctors",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0EA5E9),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Search Bar
              Padding(
                padding: EdgeInsets.all(20),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: TextFormField(
                    controller: _searchController,
                    onChanged: (value) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: "Search doctors by name, department...",
                      hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
                      prefixIcon: Icon(Iconsax.search_normal, color: Color(0xFF0EA5E9)),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              icon: Icon(Iconsax.close_circle, color: Color(0xFF9CA3AF)),
                              onPressed: () {
                                _searchController.clear();
                                setState(() {});
                              },
                            )
                          : null,
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    ),
                  ),
                ),
              ),

              // Department Filter Chips
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                height: 60,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: departments.length,
                  itemBuilder: (context, index) {
                    final dept = departments[index];
                    final isSelected = _selectedDepartment == dept;
                    
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedDepartment = dept;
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
                              dept == 'All' ? Iconsax.category : Iconsax.health,
                              size: 14,
                              color: isSelected ? Colors.white : Color(0xFF6B7280),
                            ),
                            SizedBox(width: 6),
                            Text(
                              dept,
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
                  },
                ),
              ),

              Expanded(
                child: RefreshIndicator(
                  onRefresh: _fetchDoctors,
                  color: Color(0xFF0EA5E9),
                  child: isLoading
                      ? _buildLoadingState()
                      : filteredDoctors.isEmpty
                          ? _buildEmptyState()
                          : ListView.builder(
                              padding: EdgeInsets.all(20),
                              itemCount: filteredDoctors.length,
                              itemBuilder: (context, index) {
                                final doc = filteredDoctors[index];
                                return _buildDoctorCard(doc, index);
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

  Widget _buildDoctorCard(Map<String, dynamic> doc, int index) {
    final doctorName = doc['DoctorName'] ?? "Unknown Doctor";
    final specialization = doc['Department'] ?? 'General Medicine';
    final place = doc['Place'] ?? 'Not specified';
    final phone = doc['contact_no'].toString() ?? 'Not available';
    final doctorId = doc['id'] ?? 0;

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
              // Doctor Profile Section
              Padding(
                padding: EdgeInsets.all(20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Doctor Avatar
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: Color(0xFFE0F2FE),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        Iconsax.profile_circle,
                        size: 40,
                        color: Color(0xFF0EA5E9),
                      ),
                    ),
                    
                    SizedBox(width: 16),
                    
                    // Doctor Details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Dr. $doctorName",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                          
                          SizedBox(height: 8),
                          
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: Color(0xFFF0F9FF),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              specialization,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF0EA5E9),
                              ),
                            ),
                          ),
                          
                          SizedBox(height: 12),
                          
                          // Doctor Info Row
                          Row(
                            children: [
                              Icon(Iconsax.location, size: 16, color: Color(0xFF6B7280)),
                              SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  place,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF6B7280),
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          
                          SizedBox(height: 8),
                          
                          Row(
                            children: [
                              Icon(Iconsax.call, size: 16, color: Color(0xFF6B7280)),
                              SizedBox(width: 6),
                              Text(
                                phone,
                                style: TextStyle(
                                  fontSize: 14,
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
              
              // Action Button Section
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                decoration: BoxDecoration(
                  color: Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                ),
                child: Row(
                  children: [
                    // Expanded(
                    //   child: OutlinedButton.icon(
                    //     onPressed: () {
                    //       // View doctor details or schedule
                    //     },
                    //     icon: Icon(Iconsax.calendar_1, size: 18),
                    //     label: Text("View Schedule"),
                    //     style: OutlinedButton.styleFrom(
                    //       foregroundColor: Color(0xFF6B7280),
                    //       side: BorderSide(color: Color(0xFFD1D5DB)),
                    //       padding: EdgeInsets.symmetric(vertical: 12),
                    //       shape: RoundedRectangleBorder(
                    //         borderRadius: BorderRadius.circular(10),
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    
                    SizedBox(width: 12),
                    
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DoctorBookingPage(
                                doctorId: doctorId,
                                doctorName: doctorName,
                                specialization: specialization,
                              ),
                            ),
                          );
                        },
                        icon: Icon(Iconsax.calendar_add, size: 18),
                        label: Text("Book Appointment"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF0EA5E9),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 0,
                        ),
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
      itemCount: 4,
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
              child: Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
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
                          width: 150,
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
        height: MediaQuery.of(context).size.height * 0.6,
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
                Iconsax.profile_2user,
                size: 70,
                color: Color(0xFF9CA3AF),
              ),
            ),
            SizedBox(height: 24),
            Text(
              _searchController.text.isNotEmpty
                  ? "No Doctors Found"
                  : "No Doctors Available",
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
                _searchController.text.isNotEmpty
                    ? "No doctors match your search. Try a different search term."
                    : "There are currently no doctors listed for this hospital.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF6B7280),
                  fontSize: 15,
                ),
              ),
            ),
            SizedBox(height: 32),
            if (_searchController.text.isNotEmpty)
              ElevatedButton(
                onPressed: () {
                  _searchController.clear();
                  setState(() {});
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
                    Icon(Iconsax.refresh, size: 20),
                    SizedBox(width: 8),
                    Text("Clear Search"),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}