// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:vitasafe/login_api.dart';
// import 'package:vitasafe/reg_api.dart';

// class VolunteerTaskAssignmentPage extends StatefulWidget {

//   const VolunteerTaskAssignmentPage({super.key});

//   @override
//   State<VolunteerTaskAssignmentPage> createState() =>
//       _VolunteerTaskAssignmentPageState();
// }

// class _VolunteerTaskAssignmentPageState
//     extends State<VolunteerTaskAssignmentPage> {
//   final Dio dio = Dio();

//   List tasks = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     fetchTasks();
//   }

//   /// 🔹 GET TASKS
//   Future<void> fetchTasks() async {
//     try {
//       final response =
//           await dio.get("$baseurl/ViewTask/$lid");

//           print(response.data);

//       setState(() {
//         tasks = response.data;
//         isLoading = false;
//       });
//     } catch (e) {
//       debugPrint("Fetch error: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Failed to load tasks")),
//       );
//     }
//   }

//   /// 🔹 UPDATE TASK STATUS
//   Future<void> markCompleted(int taskId) async {
//     try {
//       await dio.put(
//         "$baseurl/ViewTask/$taskId",
//         data: {"Status": "Completed"},
//       );

//       fetchTasks();

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Task marked as completed")),
//       );
//     } catch (e) {
//       debugPrint("Update error: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Failed to update task")),
//       );
//     }
//   }

//   Color statusColor(String status) {
//     switch (status) {
//       case "Completed":
//         return Colors.green;
//       case "Assigned":
//         return Colors.orange;
//       default:
//         return Colors.redAccent;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Volunteer Task Assignment"),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : ListView.builder(
//               padding: const EdgeInsets.all(12),
//               itemCount: tasks.length,
//               itemBuilder: (context, index) {
//                 final task = tasks[index];

//                 return Card(
//                   elevation: 3,
//                   margin: const EdgeInsets.symmetric(vertical: 10),
//                   child: Padding(
//                     padding: const EdgeInsets.all(15),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           task["TaskName"] ?? "",
//                           style: const TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.deepPurple),
//                         ),
//                         const SizedBox(height: 8),
//                         Text(
//                           task["TaskDescription"] ?? "",
//                           style: const TextStyle(fontSize: 14),
//                         ),
//                         const SizedBox(height: 12),
//                         Row(
//                           mainAxisAlignment:
//                               MainAxisAlignment.spaceBetween,
//                           children: [
//                             Container(
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 10, vertical: 5),
//                               decoration: BoxDecoration(
//                                 color: statusColor(task["Status"]),
//                                 borderRadius:
//                                     BorderRadius.circular(8),
//                               ),
//                               child: Text(
//                                 task["Status"],
//                                 style: const TextStyle(
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.bold),
//                               ),
//                             ),
//                             if (task["Status"] != "Completed")
//                               ElevatedButton(
//                                 onPressed: () =>
//                                     markCompleted(task["id"]),
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor:
//                                       Colors.deepPurple,
//                                 ),
//                                 child: const Text(
//                                   "Mark Completed",
//                                   style: TextStyle(color: Colors.white),
//                                 ),
//                               ),
//                           ],
//                         )
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:vitasafe/login_api.dart';
import 'package:vitasafe/reg_api.dart';
import 'package:intl/intl.dart';

class VolunteerTaskAssignmentPage extends StatefulWidget {
  const VolunteerTaskAssignmentPage({super.key});

  @override
  State<VolunteerTaskAssignmentPage> createState() =>
      _VolunteerTaskAssignmentPageState();
}

class _VolunteerTaskAssignmentPageState
    extends State<VolunteerTaskAssignmentPage> {
  final Dio dio = Dio();
  List tasks = [];
  bool isLoading = true;
  bool _isRefreshing = false;
  String _filterStatus = 'All';
  String _sortBy = 'date';

  @override
  void initState() {
    super.initState();
    fetchTasks();
  }

  Future<void> fetchTasks() async {
    try {
      setState(() => _isRefreshing = true);
      final response = await dio.get("$baseurl/ViewTask/$lid");
      print(response.data);

      List fetchedTasks = response.data;
      
      // Sort tasks by date (newest first) or status
      fetchedTasks.sort((a, b) {
        if (_sortBy == 'date') {
          final dateA = DateTime.tryParse(a['created_at'] ?? '');
          final dateB = DateTime.tryParse(b['created_at'] ?? '');
          if (dateA == null || dateB == null) return 0;
          return dateB.compareTo(dateA);
        } else if (_sortBy == 'status') {
          // Sort by status: Assigned -> Pending -> Completed
          final statusOrder = {'Assigned': 0, 'Pending': 1, 'Completed': 2};
          int orderA = statusOrder[a['Status']] ?? 3;
          int orderB = statusOrder[b['Status']] ?? 3;
          return orderA.compareTo(orderB);
        }
        return 0;
      });

      setState(() {
        tasks = fetchedTasks;
        isLoading = false;
        _isRefreshing = false;
      });
    } catch (e) {
      debugPrint("Fetch error: $e");
      setState(() {
        isLoading = false;
        _isRefreshing = false;
      });
      _showErrorSnackBar('Failed to load tasks');
    }
  }

  List get filteredTasks {
    if (_filterStatus == 'All') return tasks;
    return tasks.where((task) => task["Status"] == _filterStatus).toList();
  }

  Future<void> markCompleted(int taskId) async {
    try {
      await dio.put(
        "$baseurl/ViewTask/$taskId",
        data: {"Status": "Completed"},
      );

      fetchTasks();

      _showSuccessSnackBar('Task marked as completed');
    } catch (e) {
      debugPrint("Update error: $e");
      _showErrorSnackBar('Failed to update task');
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case "completed":
        return Colors.green;
      case "assigned":
        return Colors.blue;
      case "pending":
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case "completed":
        return Icons.check_circle;
      case "assigned":
        return Icons.assignment_turned_in;
      case "pending":
        return Icons.pending;
      default:
        return Icons.assignment;
    }
  }

  String _formatDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return 'No date';
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('MMM dd, yyyy • hh:mm a').format(date);
    } catch (e) {
      return dateString;
    }
  }

  Widget _buildTaskCard(Map<String, dynamic> task) {
    final status = task["Status"] ?? "Unknown";
    final isCompleted = status.toLowerCase() == "completed";
    
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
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
              _getStatusColor(status).withOpacity(0.05),
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Task Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: _getStatusColor(status).withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.assignment,
                            color: _getStatusColor(status),
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            task["TaskName"] ?? "Untitled Task",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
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
                      border: Border.all(color: _getStatusColor(status)),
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
              
              const SizedBox(height: 16),
              
              // Task Description
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.description,
                    size: 18,
                    color: Colors.grey[600],
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Description',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          task["TaskDescription"] ?? "No description provided",
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black87,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // Date Information
              if (task["created_at"] != null)
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      size: 16,
                      color: Colors.grey[500],
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _formatDate(task["created_at"]),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              
              const SizedBox(height: 20),
              
              // Action Button
              if (!isCompleted)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => markCompleted(task["id"]),
                    icon: const Icon(Icons.check_circle, size: 18),
                    label: const Text('MARK AS COMPLETED'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 2,
                      shadowColor: Colors.green.withOpacity(0.3),
                    ),
                  ),
                ),
              
              // Completed Message
              if (isCompleted)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.green.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Task completed successfully',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.green[800],
                            fontWeight: FontWeight.w500,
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                          width: 150,
                          height: 16,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: 80,
                      height: 24,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  width: 200,
                  height: 12,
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

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Task Assignments',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: fetchTasks,
            tooltip: 'Refresh Tasks',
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
                      _buildFilterChip('Assigned', Icons.assignment),
                      _buildFilterChip('Pending', Icons.pending),
                      _buildFilterChip('Completed', Icons.check_circle),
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
                                fetchTasks();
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
          
          // Task Statistics
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.assignment_turned_in,
                      color: Colors.deepPurple,
                      size: 18,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Task Overview',
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                Text(
                  '${filteredTasks.length} tasks',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.deepPurple,
                  ),
                ),
              ],
            ),
          ),
          
          // Tasks List
          Expanded(
            child: isLoading
                ? _buildLoadingSkeleton()
                : filteredTasks.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.assignment_late,
                              size: 80,
                              color: Colors.grey[300],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              _filterStatus == 'All'
                                  ? 'No tasks assigned yet'
                                  : 'No $_filterStatus tasks',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'New tasks will appear here when assigned',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[500],
                              ),
                            ),
                            const SizedBox(height: 20),
                            OutlinedButton.icon(
                              onPressed: fetchTasks,
                              icon: const Icon(Icons.refresh),
                              label: const Text('Refresh'),
                            ),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: fetchTasks,
                        color: Colors.deepPurple,
                        child: ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: filteredTasks.length,
                          itemBuilder: (context, index) {
                            return _buildTaskCard(filteredTasks[index]);
                          },
                        ),
                      ),
          ),
          
          // Information Footer
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.deepPurple.withOpacity(0.05),
              border: Border(
                top: BorderSide(color: Colors.deepPurple.withOpacity(0.2)),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline,
                  color: Colors.deepPurple,
                  size: 18,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Mark tasks as completed once you\'ve finished them. '
                    'Completed tasks will be reviewed by coordinators.',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.deepPurple[800],
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: fetchTasks,
        icon: const Icon(Icons.refresh),
        label: const Text('Refresh'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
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
        selectedColor: Colors.deepPurple,
        checkmarkColor: Colors.white,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Colors.grey[700],
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: isSelected ? Colors.deepPurple : Colors.grey[300]!,
          ),
        ),
      ),
    );
  }
}