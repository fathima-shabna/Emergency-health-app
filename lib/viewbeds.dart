// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:vitasafe/BedBook.dart';
// import 'package:vitasafe/reg_api.dart';


// class BedListPage extends StatefulWidget {
//   final int hospitalId;
//   final String hospitalName;

//   const BedListPage({
//     super.key,
//     required this.hospitalId,
//     required this.hospitalName,
//   });

//   @override
//   State<BedListPage> createState() => _BedListPageState();
// }

// class _BedListPageState extends State<BedListPage> {
//   List beds = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _fetchBeds();
//   }

//   Future<void> _fetchBeds() async {
//     try {
//       final response =
//           await Dio().get('$baseurl/view_bed/${widget.hospitalId}');
//       print(response.data);

//       if (response.statusCode == 200) {
//         setState(() {
//           beds = response.data;
//           isLoading = false;
//         });
//       }
//     } catch (e) {
//       print("Error fetching beds: $e");
//       setState(() => isLoading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Beds - ${widget.hospitalName}"),
//         backgroundColor: Colors.blue,
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : beds.isEmpty
//               ? const Center(child: Text("No Beds Available"))
//               : ListView.builder(
//                   itemCount: beds.length,
//                   itemBuilder: (context, index) {
//                     final bed = beds[index];

//                     return Card(
//                       elevation: 3,
//                       margin:
//                           const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//                       child: ListTile(
//                         title: Text(
//                           "Ward: ${bed['ward']}",
//                           style: const TextStyle(
//                               fontWeight: FontWeight.bold,
//                               color: Colors.blueAccent),
//                         ),
//                         subtitle: Text(
//                             "Beds Available: ${bed['count'] ?? 0}"),
//                         trailing: ElevatedButton(
//                           onPressed: () {
//                             Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                     builder: (context) => BedBookPage(
//                                           bedId: bed['bed_id'],
//                                         )));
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

import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:vitasafe/BedBook.dart';
import 'package:vitasafe/reg_api.dart';
import 'package:intl/intl.dart';

class BedListPage extends StatefulWidget {
  final int hospitalId;
  final String hospitalName;

  const BedListPage({
    super.key,
    required this.hospitalId,
    required this.hospitalName,
  });

  @override
  State<BedListPage> createState() => _BedListPageState();
}

class _BedListPageState extends State<BedListPage> {
  List beds = [];
  bool isLoading = true;
  bool _isRefreshing = false;
  String _searchQuery = '';
  String _selectedWard = 'All';

  @override
  void initState() {
    super.initState();
    _fetchBeds();
  }

  Future<void> _fetchBeds() async {
    try {
      setState(() => _isRefreshing = true);
      
      final response =
          await Dio().get('$baseurl/view_bed/${widget.hospitalId}');
      print(response.data);

      if (response.statusCode == 200) {
        setState(() {
          beds = response.data;
          isLoading = false;
          _isRefreshing = false;
        });
      }
    } catch (e) {
      print("Error fetching beds: $e");
      setState(() {
        isLoading = false;
        _isRefreshing = false;
      });
      _showErrorSnackBar('Failed to load bed information');
    }
  }

  List get filteredBeds {
    List result = beds;

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      result = result.where((bed) {
        final ward = bed['ward']?.toString().toLowerCase() ?? '';
        final bedType = bed['bed_type']?.toString().toLowerCase() ?? '';
        return ward.contains(_searchQuery.toLowerCase()) ||
               bedType.contains(_searchQuery.toLowerCase());
      }).toList();
    }

    // Filter by ward
    if (_selectedWard != 'All') {
      result = result.where((bed) {
        final ward = bed['ward']?.toString() ?? '';
        return ward == _selectedWard;
      }).toList();
    }

    return result;
  }

  List<String> get availableWards {
    Set<String> wards = {'All'};
    for (var bed in beds) {
      if (bed['ward'] != null) {
        wards.add(bed['ward'].toString());
      }
    }
    return wards.toList();
  }

  Color _getAvailabilityColor(int count) {
    if (count >= 10) return Colors.green;
    if (count >= 5) return Colors.blue;
    if (count >= 1) return Colors.orange;
    return Colors.red;
  }

  String _getAvailabilityText(int count) {
    if (count >= 10) return 'Plenty Available';
    if (count >= 5) return 'Good Availability';
    if (count >= 1) return 'Limited Beds';
    return 'No Beds Available';
  }

  Widget _buildBedCard(Map<String, dynamic> bed) {
    final ward = bed['ward']?.toString() ?? 'General Ward';
    final count = bed['count'] ?? 0;
    final bedId = bed['bed_id']?.toString() ?? 'N/A';
    final bedType = bed['bed_type']?.toString() ?? 'General';
    final rate = bed['rate_per_day']?.toString() ?? 'Not specified';
    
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
              Colors.blue[50]!,
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with ward name and availability
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.blue.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.bed,
                              color: Colors.blue,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            ward,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.only(left: 44),
                        child: Text(
                          bedType,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ),
                    ],
                  ),
                  
                  // Availability indicator
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: _getAvailabilityColor(count).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _getAvailabilityColor(count),
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          count.toString(),
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: _getAvailabilityColor(count),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Available',
                          style: TextStyle(
                            fontSize: 10,
                            color: _getAvailabilityColor(count),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 20),
              
              // Availability status text
              Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    size: 16,
                    color: _getAvailabilityColor(count),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _getAvailabilityText(count),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: _getAvailabilityColor(count),
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 20),
              
              // Bed Details
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildDetailItem('Bed ID', bedId),
                        _buildDetailItem('Rate/Day', rate),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Additional details if available
                    if (bed['facilities'] != null)
                      Row(
                        children: [
                          Icon(
                            Icons.medical_services,
                            size: 14,
                            color: Colors.green,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              bed['facilities'].toString(),
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Action Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: count > 0
                      ? () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => BedBookPage(
                                bedId: bed['bed_id'],
                                wardName: ward,
                                hospitalName: widget.hospitalName,
                              ),
                            ),
                          );
                        }
                      : null,
                  icon: const Icon(Icons.book_online, size: 18),
                  label: Text(
                    count > 0 ? 'BOOK BED NOW' : 'NO BEDS AVAILABLE',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: count > 0 ? Colors.blue : Colors.grey,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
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

  Widget _buildDetailItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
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
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              width: 120,
                              height: 20,
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: 100,
                          height: 16,
                          margin: const EdgeInsets.only(left: 48),
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: 60,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(8),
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
                const SizedBox(height: 20),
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

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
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
              'Hospital Beds',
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
        backgroundColor: Colors.blue,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _fetchBeds,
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
                      hintText: 'Search by ward or bed type...',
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
                
                // Ward Filter
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: availableWards.map((ward) {
                      final isSelected = _selectedWard == ward;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(ward),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() => _selectedWard = selected ? ward : 'All');
                          },
                          selectedColor: Colors.blue.withOpacity(0.2),
                          checkmarkColor: Colors.blue,
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.blue : Colors.grey[700],
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(
                              color: isSelected ? Colors.blue : Colors.grey[300]!,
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
          
          // Bed Statistics
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.bed,
                      color: Colors.blue,
                      size: 18,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Bed Availability',
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                Text(
                  '${filteredBeds.length} wards',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
          ),
          
          // Availability Legend
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildLegendItem(Colors.green, 'Plenty'),
                _buildLegendItem(Colors.blue, 'Good'),
                _buildLegendItem(Colors.orange, 'Limited'),
                _buildLegendItem(Colors.red, 'None'),
              ],
            ),
          ),
          
          // Beds List
          Expanded(
            child: isLoading
                ? _buildLoadingSkeleton()
                : filteredBeds.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.bed_outlined,
                              size: 80,
                              color: Colors.grey[300],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              _searchQuery.isNotEmpty || _selectedWard != 'All'
                                  ? 'No beds match your search'
                                  : 'No beds available at this hospital',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Please check back later or try another hospital',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[500],
                              ),
                            ),
                            const SizedBox(height: 20),
                            OutlinedButton.icon(
                              onPressed: _fetchBeds,
                              icon: const Icon(Icons.refresh),
                              label: const Text('Refresh'),
                            ),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: _fetchBeds,
                        color: Colors.blue,
                        child: ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: filteredBeds.length,
                          itemBuilder: (context, index) {
                            return _buildBedCard(filteredBeds[index]);
                          },
                        ),
                      ),
          ),
          
          // Information Footer
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.05),
              border: Border(
                top: BorderSide(color: Colors.blue.withOpacity(0.2)),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.info_outline,
                    color: Colors.blue,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Important Information',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Bed availability updates in real-time. Booking requires '
                        'patient details and doctor\'s recommendation.',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.blue[800],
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

  Widget _buildLegendItem(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[700],
          ),
        ),
      ],
    );
  }
}