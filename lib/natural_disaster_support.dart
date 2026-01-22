// import 'package:flutter/material.dart';

// class NaturalDisasterPage extends StatefulWidget {
//   const NaturalDisasterPage({super.key});

//   @override
//   State<NaturalDisasterPage> createState() => _NaturalDisasterPageState();
// }

// class _NaturalDisasterPageState extends State<NaturalDisasterPage> {
//   final TextEditingController locationController = TextEditingController();
//   final TextEditingController descriptionController = TextEditingController();
//   bool isSubmitting = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Natural Disaster Support"),
//         backgroundColor: Colors.redAccent,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               "Report a Disaster Situation",
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 20),

//             TextField(
//               controller: locationController,
//               decoration: InputDecoration(
//                 labelText: "Affected Location",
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
//                 labelText: "Disaster Details (Optional)",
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
//                 icon: const Icon(Icons.public),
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
//         const SnackBar(content: Text("Please enter the affected location.")),
//       );
//       return;
//     }

//     setState(() => isSubmitting = true);
//     await Future.delayed(const Duration(seconds: 2));
//     setState(() => isSubmitting = false);

//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Disaster alert sent!")),
//     );

//     locationController.clear();
//     descriptionController.clear();
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class NaturalDisasterPage extends StatefulWidget {
  const NaturalDisasterPage({super.key});

  @override
  State<NaturalDisasterPage> createState() => _NaturalDisasterPageState();
}

class _NaturalDisasterPageState extends State<NaturalDisasterPage> {
  final TextEditingController locationController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  bool isSubmitting = false;
  bool _useCurrentLocation = true;
  
  // Disaster types with icons and colors
  final List<Map<String, dynamic>> disasterTypes = [
    {
      'type': 'Flood', 
      'icon': Icons.water_damage, 
      'color': Colors.blue,
      'info': 'Flash floods, river overflow'
    },
    {
      'type': 'Earthquake', 
      'icon': Icons.terrain, 
      'color': Colors.brown,
      'info': 'Seismic activity, tremors'
    },
    {
      'type': 'Cyclone/Hurricane', 
      'icon': Icons.storm, 
      'color': Colors.blueGrey,
      'info': 'Strong winds, heavy rain'
    },
    {
      'type': 'Wildfire', 
      'icon': Icons.local_fire_department, 
      'color': Colors.orange,
      'info': 'Forest fire, bushfire'
    },
    {
      'type': 'Landslide', 
      'icon': Icons.landslide, 
      'color': Colors.orangeAccent,
      'info': 'Mudslide, slope failure'
    },
    {
      'type': 'Tsunami', 
      'icon': Icons.waves, 
      'color': Colors.blueAccent,
      'info': 'Ocean wave disaster'
    },
    {
      'type': 'Drought', 
      'icon': Icons.wb_sunny, 
      'color': Colors.amber,
      'info': 'Water scarcity, crop failure'
    },
    {
      'type': 'Volcano', 
      'icon': Icons.volcano, 
      'color': Colors.deepOrange,
      'info': 'Volcanic eruption, ash fall'
    },
  ];
  
  // Severity levels
  final List<Map<String, dynamic>> severityLevels = [
    {'level': 'Low', 'color': Colors.green, 'icon': Icons.warning_amber},
    {'level': 'Medium', 'color': Colors.orange, 'icon': Icons.warning},
    {'level': 'High', 'color': Colors.red, 'icon': Icons.warning_rounded},
    {'level': 'Critical', 'color': Colors.deepPurple, 'icon': Icons.error},
  ];
  
  String? _selectedDisasterType;
  String? _selectedSeverity;
  bool _needEvacuation = false;
  bool _needRescue = false;
  bool _needShelter = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          '🌪️ Disaster Alert',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.orange[800],
        elevation: 0,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.deepOrange,
          statusBarIconBrightness: Brightness.light,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Disaster Header with Alert
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.orange[800]!,
                    Colors.orange[600]!,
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
                    'Report Natural Disaster',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Alert authorities and request emergency assistance',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.9),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            
            // Main Form
            Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Disaster Type Selection
                  _buildSectionTitle('Type of Disaster', Icons.crisis_alert),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: disasterTypes.map((disaster) {
                      final bool isSelected = _selectedDisasterType == disaster['type'];
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedDisasterType = disaster['type'];
                          });
                        },
                        child: Container(
                          width: MediaQuery.of(context).size.width * 0.43,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isSelected 
                                ? disaster['color'] 
                                : disaster['color'].withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected 
                                  ? disaster['color'] 
                                  : Colors.grey.shade300,
                              width: isSelected ? 2 : 1,
                            ),
                          ),
                          child: Column(
                            children: [
                              Icon(
                                disaster['icon'],
                                size: 28,
                                color: isSelected ? Colors.white : disaster['color'],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                disaster['type'],
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: isSelected ? Colors.white : disaster['color'],
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                disaster['info'],
                                style: TextStyle(
                                  fontSize: 10,
                                  color: isSelected ? Colors.white70 : Colors.grey[600],
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Severity Level
                  _buildSectionTitle('Severity Level', Icons.speed),
                  const SizedBox(height: 12),
                  Row(
                    children: severityLevels.map((severity) {
                      final bool isSelected = _selectedSeverity == severity['level'];
                      return Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedSeverity = severity['level'];
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: isSelected 
                                  ? severity['color'] 
                                  : severity['color'].withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: isSelected 
                                    ? severity['color'] 
                                    : Colors.grey.shade300,
                              ),
                            ),
                            child: Column(
                              children: [
                                Icon(
                                  severity['icon'],
                                  color: isSelected ? Colors.white : severity['color'],
                                  size: 20,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  severity['level'],
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: isSelected ? Colors.white : severity['color'],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Assistance Needed
                  _buildSectionTitle('Assistance Needed', Icons.assist_walker),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _buildAssistanceChip('Evacuation', Icons.directions_walk, _needEvacuation),
                      _buildAssistanceChip('Rescue', Icons.emergency, _needRescue),
                      _buildAssistanceChip('Shelter', Icons.home_work, _needShelter),
                      _buildAssistanceChip('Medical', Icons.medical_services, false),
                      _buildAssistanceChip('Food/Water', Icons.restaurant, false),
                      _buildAssistanceChip('Communication', Icons.phone, false),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Location Details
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
                          color: Colors.orange.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.gps_fixed,
                          color: Colors.orange[800],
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
                            : 'Enter affected area manually',
                        style: const TextStyle(fontSize: 12),
                      ),
                      trailing: Switch(
                        value: _useCurrentLocation,
                        activeColor: Colors.orange[800],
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
                      labelText: 'Affected Area',
                      hintText: 'Enter exact location, district, or coordinates',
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
                  
                  // Additional Details
                  _buildSectionTitle('Additional Information', Icons.description),
                  const SizedBox(height: 12),
                  TextField(
                    controller: descriptionController,
                    decoration: InputDecoration(
                      labelText: 'Damage details, people affected, immediate threats',
                      hintText: 'Describe the situation, damage extent, number of people affected, etc.',
                      prefixIcon: const Icon(Icons.info),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    maxLines: 4,
                  ),
                  
                  const SizedBox(height: 8),
                  Text(
                    'Provide specific details to help emergency services respond effectively',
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
                          onPressed: _callNDRF,
                          icon: const Icon(Icons.phone, size: 18),
                          label: const Text('Call NDRF'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            side: BorderSide(color: Colors.orange[800]!),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _viewSafetyTips,
                          icon: const Icon(Icons.safety_check, size: 18),
                          label: const Text('Safety Tips'),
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
                          : const Icon(Icons.warning_amber, size: 20),
                      label: Text(
                        isSubmitting ? 'SENDING DISASTER ALERT...' : 'SEND DISASTER ALERT',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange[800],
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 3,
                        shadowColor: Colors.orange.withOpacity(0.3),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Emergency Information Card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.orange.withOpacity(0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(
                              Icons.emergency,
                              color: Colors.orange,
                              size: 20,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Emergency Contacts',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.orange,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildContactRow('NDRF Helpline', '1070'),
                        _buildContactRow('Disaster Management', '108'),
                        _buildContactRow('Fire Services', '101'),
                        _buildContactRow('Police', '100'),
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
        Icon(icon, color: Colors.orange[800], size: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildAssistanceChip(String label, IconData icon, bool selected) {
    return ChoiceChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16),
          const SizedBox(width: 6),
          Text(label),
        ],
      ),
      selected: selected,
      onSelected: (bool value) {
        setState(() {
          if (label == 'Evacuation') _needEvacuation = value;
          if (label == 'Rescue') _needRescue = value;
          if (label == 'Shelter') _needShelter = value;
        });
      },
      selectedColor: Colors.orange[100],
      checkmarkColor: Colors.orange[800],
      labelStyle: TextStyle(
        color: selected ? Colors.orange[800] : Colors.black87,
        fontWeight: selected ? FontWeight.bold : FontWeight.normal,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: selected ? Colors.orange[800]! : Colors.grey.shade300,
        ),
      ),
    );
  }

  Widget _buildContactRow(String service, String number) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            service,
            style: const TextStyle(fontSize: 14),
          ),
          Row(
            children: [
              Icon(Icons.phone, size: 14, color: Colors.orange[800]),
              const SizedBox(width: 6),
              Text(
                number,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.orange[800],
                ),
              ),
            ],
          ),
        ],
      ),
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
    // Validate disaster type
    if (_selectedDisasterType == null) {
      _showErrorDialog('Please select the type of disaster');
      return;
    }

    // Validate severity
    if (_selectedSeverity == null) {
      _showErrorDialog('Please select the severity level');
      return;
    }

    // Validate location
    if (locationController.text.isEmpty) {
      _showErrorDialog('Please enter the affected location');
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
            Text('Missing Information'),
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
            Text('Alert Sent Successfully!'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Disaster: $_selectedDisasterType',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Your disaster alert has been sent to:',
            ),
            const SizedBox(height: 12),
            _buildAlertRecipient('Local Authorities'),
            _buildAlertRecipient('NDRF Teams'),
            _buildAlertRecipient('Disaster Management'),
            _buildAlertRecipient('Nearby Hospitals'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Stay in a safe location. Emergency teams have been notified and will respond as soon as possible.',
                style: TextStyle(fontSize: 12),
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
                _selectedDisasterType = null;
                _selectedSeverity = null;
                _needEvacuation = false;
                _needRescue = false;
                _needShelter = false;
                locationController.clear();
                descriptionController.clear();
                _useCurrentLocation = true;
              });
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  Widget _buildAlertRecipient(String recipient) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          const Icon(Icons.check, size: 16, color: Colors.green),
          const SizedBox(width: 8),
          Text(recipient),
        ],
      ),
    );
  }

  void _callNDRF() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('NDRF Emergency'),
        content: const Text('This would connect to National Disaster Response Force helpline (1070).'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange[800],
            ),
            child: const Text('Call 1070'),
          ),
        ],
      ),
    );
  }

  void _viewSafetyTips() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(
            title: const Text('Disaster Safety Tips'),
            backgroundColor: Colors.orange[800],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildSafetyTip(
                'During Floods',
                'Move to higher ground, avoid walking through moving water, do not drive into flooded areas.',
              ),
              _buildSafetyTip(
                'During Earthquakes',
                'Drop, Cover, and Hold On. Stay indoors until shaking stops, stay away from windows.',
              ),
              _buildSafetyTip(
                'During Cyclones',
                'Stay indoors, keep emergency kit ready, secure loose objects, listen to weather updates.',
              ),
              _buildSafetyTip(
                'During Wildfires',
                'Evacuate immediately if ordered, close all windows and doors, wet down your house if possible.',
              ),
              _buildSafetyTip(
                'General Emergency Kit',
                'Water, non-perishable food, flashlight, first aid kit, medications, important documents.',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSafetyTip(String title, String description) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.orange,
              ),
            ),
            const SizedBox(height: 8),
            Text(description),
          ],
        ),
      ),
    );
  }
}