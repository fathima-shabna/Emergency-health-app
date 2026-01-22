// import 'package:flutter/material.dart';

// class MedicalEmergencyPage extends StatefulWidget {
//   const MedicalEmergencyPage({super.key});

//   @override
//   State<MedicalEmergencyPage> createState() => _MedicalEmergencyPageState();
// }

// class _MedicalEmergencyPageState extends State<MedicalEmergencyPage> {
//   final TextEditingController locationController = TextEditingController();
//   final TextEditingController descriptionController = TextEditingController();
//   bool isSubmitting = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Medical Emergency"),
//         backgroundColor: Colors.redAccent,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               "Report a Medical Emergency",
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 20),

//             TextField(
//               controller: locationController,
//               decoration: InputDecoration(
//                 labelText: "Emergency Location",
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//             ),

//             const SizedBox(height: 16),

//             TextField(
//               controller: descriptionController,
//               maxLines: 3,
//               decoration: InputDecoration(
//                 labelText: "Patient Condition (Optional)",
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//             ),

//             const SizedBox(height: 24),

//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton.icon(
//                 onPressed: isSubmitting ? null : _submitAlert,
//                 icon: const Icon(Icons.local_hospital),
//                 label: Text(isSubmitting ? "Sending..." : "Send Alert"),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.redAccent,
//                   padding: const EdgeInsets.symmetric(vertical: 14),
//                   textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Future<void> _submitAlert() async {
//     if (locationController.text.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please enter the emergency location.")),
//       );
//       return;
//     }

//     setState(() => isSubmitting = true);
//     await Future.delayed(const Duration(seconds: 2));
//     setState(() => isSubmitting = false);

//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Medical emergency alert sent!")),
//     );

//     locationController.clear();
//     descriptionController.clear();
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MedicalEmergencyPage extends StatefulWidget {
  const MedicalEmergencyPage({super.key});

  @override
  State<MedicalEmergencyPage> createState() => _MedicalEmergencyPageState();
}

class _MedicalEmergencyPageState extends State<MedicalEmergencyPage> {
  final TextEditingController locationController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  bool isSubmitting = false;
  bool _useCurrentLocation = true;
  
  // Emergency types for quick selection
  final List<Map<String, dynamic>> emergencyTypes = [
    {'type': 'Heart Attack', 'icon': Icons.heart_broken, 'color': Colors.red},
    {'type': 'Accident', 'icon': Icons.car_crash, 'color': Colors.orange},
    {'type': 'Breathing Difficulty', 'icon': Icons.air, 'color': Colors.blue},
    {'type': 'Stroke', 'icon': Icons.accessible, 'color': Colors.purple},
    {'type': 'Severe Bleeding', 'icon': Icons.bloodtype, 'color': Colors.redAccent},
    {'type': 'Unconscious', 'icon': Icons.visibility_off, 'color': Colors.brown},
  ];
  
  String? _selectedEmergencyType;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          '🚨 Medical Emergency',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.red,
        elevation: 0,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.red,
          statusBarIconBrightness: Brightness.light,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Emergency Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.red,
                    Colors.red.shade700,
                  ],
                ),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.warning_amber_rounded,
                    size: 60,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Report Medical Emergency',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Help is on the way. Please provide details below.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.9),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            
            // Emergency Form
            Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Emergency Type Selection
                  _buildSectionTitle('Type of Emergency', Icons.category),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: emergencyTypes.map((type) {
                      final bool isSelected = _selectedEmergencyType == type['type'];
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedEmergencyType = type['type'];
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected 
                                ? type['color'] 
                                : type['color'].withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected 
                                  ? type['color'] 
                                  : Colors.grey.shade300,
                              width: isSelected ? 2 : 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                type['icon'],
                                size: 18,
                                color: isSelected ? Colors.white : type['color'],
                              ),
                              const SizedBox(width: 6),
                              Text(
                                type['type'],
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: isSelected ? Colors.white : type['color'],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Location Section
                  _buildSectionTitle('Location Details', Icons.location_on),
                  const SizedBox(height: 12),
                  
                  // Current Location Toggle
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: ListTile(
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.teal.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.gps_fixed,
                          color: Colors.teal,
                          size: 20,
                        ),
                      ),
                      title: const Text(
                        'Use Current Location',
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                      subtitle: Text(
                        _useCurrentLocation 
                            ? 'Location will be automatically detected'
                            : 'Enter location manually',
                        style: const TextStyle(fontSize: 12),
                      ),
                      trailing: Switch(
                        value: _useCurrentLocation,
                        activeColor: Colors.teal,
                        onChanged: (value) {
                          setState(() {
                            _useCurrentLocation = value;
                            if (value) {
                              locationController.text = 'Detecting location...';
                              _simulateLocationDetection();
                            } else {
                              locationController.clear();
                            }
                          });
                        },
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Location Input
                  TextField(
                    controller: locationController,
                    enabled: !_useCurrentLocation,
                    decoration: InputDecoration(
                      labelText: 'Emergency Location',
                      hintText: 'Enter exact address or landmark',
                      prefixIcon: const Icon(Icons.place),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: !_useCurrentLocation,
                      fillColor: Colors.grey[50],
                    ),
                    maxLines: 2,
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Patient Condition
                  _buildSectionTitle('Patient Condition', Icons.medical_services),
                  const SizedBox(height: 12),
                  TextField(
                    controller: descriptionController,
                    decoration: InputDecoration(
                      labelText: 'Additional Details',
                      hintText: 'Describe symptoms, age, consciousness level, etc.',
                      prefixIcon: const Icon(Icons.description),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    maxLines: 4,
                  ),
                  
                  const SizedBox(height: 8),
                  Text(
                    'Provide as much detail as possible for faster response',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Emergency Contact Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _callEmergency,
                          icon: const Icon(Icons.phone, size: 18),
                          label: const Text('Call 112'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            side: const BorderSide(color: Colors.red),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _shareLocation,
                          icon: const Icon(Icons.share, size: 18),
                          label: const Text('Share Location'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            side: const BorderSide(color: Colors.teal),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Submit Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: isSubmitting ? null : _submitAlert,
                      icon: isSubmitting
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation(Colors.white),
                              ),
                            )
                          : const Icon(Icons.send, size: 20),
                      label: Text(
                        isSubmitting ? 'SENDING ALERT...' : 'SEND EMERGENCY ALERT',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 3,
                        shadowColor: Colors.red.withOpacity(0.3),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Important Note
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.orange.withOpacity(0.3)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.info_outline,
                          color: Colors.orange,
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Important: This alert will be sent to nearby hospitals, '
                            'ambulances, and registered volunteers. Stay with the '
                            'patient until help arrives.',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.orange.shade800,
                              height: 1.4,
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
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: Colors.red, size: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Future<void> _simulateLocationDetection() async {
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() {
        locationController.text = 'Current Location Detected (GPS)';
      });
    }
  }

  Future<void> _submitAlert() async {
    // Validate emergency type
    if (_selectedEmergencyType == null) {
      _showErrorDialog('Please select the type of emergency');
      return;
    }

    // Validate location
    if (locationController.text.isEmpty) {
      _showErrorDialog('Please enter the emergency location');
      return;
    }

    setState(() => isSubmitting = true);

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    setState(() => isSubmitting = false);

    // Show success dialog
    _showSuccessDialog();
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.error_outline, color: Colors.red),
            SizedBox(width: 10),
            Text('Error'),
          ],
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green),
            SizedBox(width: 10),
            Text('Alert Sent!'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Emergency: $_selectedEmergencyType',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Help is on the way! Emergency services have been alerted '
              'and nearby responders have been notified.',
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  Icon(Icons.access_time, size: 16),
                  SizedBox(width: 8),
                  Text('Estimated response time: 5-10 minutes'),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Clear form
              setState(() {
                _selectedEmergencyType = null;
                locationController.clear();
                descriptionController.clear();
                _useCurrentLocation = true;
              });
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _callEmergency() {
    // In a real app, this would call the emergency number
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Emergency Call'),
        content: const Text('This would call emergency services (112) in a real application.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Call 112'),
          ),
        ],
      ),
    );
  }

  void _shareLocation() {
    // In a real app, this would share location via SMS/messaging apps
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Location sharing feature - would share GPS coordinates'),
        backgroundColor: Colors.teal,
      ),
    );
  }
}