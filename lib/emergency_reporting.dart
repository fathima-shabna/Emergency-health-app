// import 'package:flutter/material.dart';

// class EmergencyReportingPage extends StatefulWidget {
//   const EmergencyReportingPage({super.key});

//   @override
//   State<EmergencyReportingPage> createState() => _EmergencyReportingPageState();
// }

// class _EmergencyReportingPageState extends State<EmergencyReportingPage> {
//   final TextEditingController typeController = TextEditingController();
//   final TextEditingController locationController = TextEditingController();
//   final TextEditingController descriptionController = TextEditingController();
//   bool isSubmitting = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Emergency Reporting"),
//         backgroundColor: Colors.redAccent,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 "Report an Emergency",
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 20),

//               TextField(
//                 controller: typeController,
//                 decoration: InputDecoration(
//                   labelText: "Emergency Type (Fire, Accident, Medical...)",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 16),

//               TextField(
//                 controller: locationController,
//                 decoration: InputDecoration(
//                   labelText: "Emergency Location",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 16),

//               TextField(
//                 controller: descriptionController,
//                 maxLines: 3,
//                 decoration: InputDecoration(
//                   labelText: "Description (Optional)",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 24),

//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton.icon(
//                   onPressed: isSubmitting ? null : _submitAlert,
//                   icon: const Icon(Icons.report),
//                   label: Text(isSubmitting ? "Sending..." : "Send Report"),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.redAccent,
//                     padding: const EdgeInsets.symmetric(vertical: 14),
//                     textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Future<void> _submitAlert() async {
//     if (typeController.text.isEmpty || locationController.text.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please fill in the required fields.")),
//       );
//       return;
//     }

//     setState(() => isSubmitting = true);
//     await Future.delayed(const Duration(seconds: 2));
//     setState(() => isSubmitting = false);

//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Emergency report submitted!")),
//     );

//     typeController.clear();
//     locationController.clear();
//     descriptionController.clear();
//   }
// }


// import 'package:flutter/material.dart';

// class EmergencyReportingPage extends StatefulWidget {
//   const EmergencyReportingPage({super.key});

//   @override
//   State<EmergencyReportingPage> createState() => _EmergencyReportingPageState();
// }

// class _EmergencyReportingPageState extends State<EmergencyReportingPage> {
//   final TextEditingController typeController = TextEditingController();
//   final TextEditingController locationController = TextEditingController();
//   final TextEditingController descriptionController = TextEditingController();
//   final TextEditingController phoneController = TextEditingController();
//   final TextEditingController affectedPeopleController = TextEditingController();
  
//   bool isSubmitting = false;
//   String? selectedSeverity;
//   String? selectedEmergencyType;
//   bool isUrgent = false;
  
//   final List<String> severityLevels = ['Low', 'Medium', 'High', 'Critical'];
//   final List<String> emergencyTypes = [
//     'Medical Emergency',
//     'Fire',
//     'Accident',
//     'Natural Disaster',
//     'Crime',
//     'Missing Person',
//     'Other'
//   ];

//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[50],
//       body: SafeArea(
//         child: SingleChildScrollView(
//           physics: const BouncingScrollPhysics(),
//           child: Column(
//             children: [
//               // Emergency Header
//               Container(
//                 height: 180,
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                     colors: [Colors.red.shade800, Colors.redAccent.shade700],
//                   ),
//                   borderRadius: const BorderRadius.only(
//                     bottomLeft: Radius.circular(30),
//                     bottomRight: Radius.circular(30),
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.red.withOpacity(0.3),
//                       blurRadius: 15,
//                       spreadRadius: 3,
//                     ),
//                   ],
//                 ),
//                 child: Stack(
//                   children: [
//                     Positioned(
//                       top: 15,
//                       left: 15,
//                       child: IconButton(
//                         icon: const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 30),
//                         onPressed: () => Navigator.pop(context),
//                       ),
//                     ),
//                     Center(
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Container(
//                             width: 70,
//                             height: 70,
//                             decoration: BoxDecoration(
//                               color: Colors.white.withOpacity(0.2),
//                               shape: BoxShape.circle,
//                             ),
//                             child: const Icon(
//                               Icons.warning_amber_rounded,
//                               size: 40,
//                               color: Colors.white,
//                             ),
//                           ),
//                           const SizedBox(height: 15),
//                           const Text(
//                             "Emergency Report",
//                             style: TextStyle(
//                               fontSize: 28,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.white,
//                               letterSpacing: 0.5,
//                             ),
//                           ),
//                           const SizedBox(height: 5),
//                           const Text(
//                             "Report emergencies immediately for quick response",
//                             style: TextStyle(
//                               fontSize: 14,
//                               color: Colors.white,
//                               height: 1.4,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               // Form Section
//               Padding(
//                 padding: const EdgeInsets.all(24.0),
//                 child: Form(
//                   key: _formKey,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Quick Actions
//                       Container(
//                         width: double.infinity,
//                         padding: const EdgeInsets.all(16),
//                         decoration: BoxDecoration(
//                           color: Colors.red.shade50,
//                           borderRadius: BorderRadius.circular(16),
//                           border: Border.all(color: Colors.red.shade100),
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Row(
//                                     children: [
//                                       Icon(Icons.phone, size: 18, color: Colors.red.shade700),
//                                       const SizedBox(width: 8),
//                                       const Text(
//                                         "Call Emergency Services",
//                                         style: TextStyle(
//                                           fontWeight: FontWeight.w600,
//                                           fontSize: 14,
//                                           color: Colors.red,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   const SizedBox(height: 8),
//                                   Text(
//                                     "Dial 112 for police, 101 for fire, 108 for ambulance",
//                                     style: TextStyle(
//                                       fontSize: 12,
//                                       color: Colors.grey[700],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             const SizedBox(width: 10),
//                             ElevatedButton.icon(
//                               onPressed: () {
//                                 // Call emergency number
//                               },
//                               icon: const Icon(Icons.call, size: 18),
//                               label: const Text("Call"),
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: Colors.red.shade600,
//                                 foregroundColor: Colors.white,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10),
//                                 ),
//                                 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),

//                       const SizedBox(height: 30),

//                       // Emergency Type
//                       _buildSectionHeader("Emergency Details"),
//                       const SizedBox(height: 18),

//                       // Emergency Type Dropdown
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             "Type of Emergency *",
//                             style: TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w500,
//                               color: Colors.grey[700],
//                               height: 1.5,
//                             ),
//                           ),
//                           const SizedBox(height: 6),
//                           DropdownButtonFormField<String>(
//                             value: selectedEmergencyType,
//                             items: emergencyTypes.map((String type) {
//                               return DropdownMenuItem<String>(
//                                 value: type,
//                                 child: Text(
//                                   type,
//                                   style: const TextStyle(fontSize: 15),
//                                 ),
//                               );
//                             }).toList(),
//                             onChanged: (String? newValue) {
//                               setState(() {
//                                 selectedEmergencyType = newValue;
//                               });
//                             },
//                             validator: (value) {
//                               if (value == null || value.isEmpty) {
//                                 return 'Please select emergency type';
//                               }
//                               return null;
//                             },
//                             decoration: InputDecoration(
//                               prefixIcon: Icon(Icons.warning_amber_outlined, 
//                                   color: Colors.red.shade600, size: 22),
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(14),
//                                 borderSide: BorderSide(color: Colors.grey.shade300, width: 1.5),
//                               ),
//                               enabledBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(14),
//                                 borderSide: BorderSide(color: Colors.grey.shade300, width: 1.5),
//                               ),
//                               focusedBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(14),
//                                 borderSide: BorderSide(color: Colors.red.shade600, width: 2),
//                               ),
//                               errorBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(14),
//                                 borderSide: BorderSide(color: Colors.red.shade400, width: 1.5),
//                               ),
//                               focusedErrorBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(14),
//                                 borderSide: BorderSide(color: Colors.red.shade600, width: 2),
//                               ),
//                               filled: true,
//                               fillColor: Colors.white,
//                               contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
//                               isDense: true,
//                             ),
//                             style: const TextStyle(color: Colors.black87, fontSize: 15),
//                             icon: Icon(Icons.arrow_drop_down_rounded, color: Colors.grey.shade600, size: 28),
//                             hint: Text(
//                               "Select emergency type",
//                               style: TextStyle(color: Colors.grey[500], fontSize: 15),
//                             ),
//                             isExpanded: true,
//                           ),
//                         ],
//                       ),

//                       const SizedBox(height: 18),

//                       // Severity Level
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             "Severity Level *",
//                             style: TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w500,
//                               color: Colors.grey[700],
//                               height: 1.5,
//                             ),
//                           ),
//                           const SizedBox(height: 6),
//                           DropdownButtonFormField<String>(
//                             value: selectedSeverity,
//                             items: severityLevels.map((String severity) {
//                               Color color;
//                               switch (severity) {
//                                 case 'Low':
//                                   color = Colors.green;
//                                   break;
//                                 case 'Medium':
//                                   color = Colors.orange;
//                                   break;
//                                 case 'High':
//                                   color = Colors.orange.shade800;
//                                   break;
//                                 case 'Critical':
//                                   color = Colors.red;
//                                   break;
//                                 default:
//                                   color = Colors.grey;
//                               }
//                               return DropdownMenuItem<String>(
//                                 value: severity,
//                                 child: Row(
//                                   children: [
//                                     Container(
//                                       width: 12,
//                                       height: 12,
//                                       decoration: BoxDecoration(
//                                         color: color,
//                                         shape: BoxShape.circle,
//                                       ),
//                                     ),
//                                     const SizedBox(width: 10),
//                                     Text(
//                                       severity,
//                                       style: const TextStyle(fontSize: 15),
//                                     ),
//                                   ],
//                                 ),
//                               );
//                             }).toList(),
//                             onChanged: (String? newValue) {
//                               setState(() {
//                                 selectedSeverity = newValue;
//                               });
//                             },
//                             validator: (value) {
//                               if (value == null || value.isEmpty) {
//                                 return 'Please select severity level';
//                               }
//                               return null;
//                             },
//                             decoration: InputDecoration(
//                               prefixIcon: Icon(Icons.speed, color: Colors.red.shade600, size: 22),
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(14),
//                                 borderSide: BorderSide(color: Colors.grey.shade300, width: 1.5),
//                               ),
//                               enabledBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(14),
//                                 borderSide: BorderSide(color: Colors.grey.shade300, width: 1.5),
//                               ),
//                               focusedBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(14),
//                                 borderSide: BorderSide(color: Colors.red.shade600, width: 2),
//                               ),
//                               errorBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(14),
//                                 borderSide: BorderSide(color: Colors.red.shade400, width: 1.5),
//                               ),
//                               filled: true,
//                               fillColor: Colors.white,
//                               contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
//                               isDense: true,
//                             ),
//                             style: const TextStyle(color: Colors.black87, fontSize: 15),
//                             icon: Icon(Icons.arrow_drop_down_rounded, color: Colors.grey.shade600, size: 28),
//                             hint: Text(
//                               "Select severity level",
//                               style: TextStyle(color: Colors.grey[500], fontSize: 15),
//                             ),
//                             isExpanded: true,
//                           ),
//                         ],
//                       ),

//                       const SizedBox(height: 18),

//                       // Urgent Checkbox
//                       Container(
//                         padding: const EdgeInsets.all(12),
//                         decoration: BoxDecoration(
//                           color: Colors.red.shade50,
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(color: Colors.red.shade100),
//                         ),
//                         child: Row(
//                           children: [
//                             Icon(Icons.flash_on, color: Colors.orange.shade700, size: 20),
//                             const SizedBox(width: 10),
//                             const Expanded(
//                               child: Text(
//                                 "This is an urgent emergency requiring immediate response",
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w500,
//                                   color: Colors.red,
//                                 ),
//                               ),
//                             ),
//                             Switch(
//                               value: isUrgent,
//                               onChanged: (value) {
//                                 setState(() {
//                                   isUrgent = value;
//                                 });
//                               },
//                               activeColor: Colors.red,
//                               activeTrackColor: Colors.red.shade200,
//                             ),
//                           ],
//                         ),
//                       ),

//                       const SizedBox(height: 30),

//                       // Location & Contact Info
//                       _buildSectionHeader("Location & Contact"),
//                       const SizedBox(height: 18),

//                       // Location
//                       _buildTextField(
//                         controller: locationController,
//                         label: "Emergency Location *",
//                         icon: Icons.location_on_outlined,
//                         hintText: "Enter exact address, landmark, or coordinates",
//                         validator: (value) {
//                           if (value == null || value.isEmpty) {
//                             return 'Please enter emergency location';
//                           }
//                           if (value.length < 5) {
//                             return 'Please provide a more specific location';
//                           }
//                           return null;
//                         },
//                       ),

//                       const SizedBox(height: 18),

//                       // Phone Number
//                       _buildTextField(
//                         controller: phoneController,
//                         label: "Your Contact Number *",
//                         icon: Icons.phone_android_outlined,
//                         keyboardType: TextInputType.phone,
//                         hintText: "Enter your mobile number",
//                         validator: (value) {
//                           if (value == null || value.isEmpty) {
//                             return 'Please enter contact number';
//                           }
//                           if (!RegExp(r'^[0-9]{10,15}$').hasMatch(value)) {
//                             return 'Enter valid phone number (10-15 digits)';
//                           }
//                           return null;
//                         },
//                       ),

//                       const SizedBox(height: 18),

//                       // Affected People
//                       _buildTextField(
//                         controller: affectedPeopleController,
//                         label: "Number of People Affected",
//                         icon: Icons.people_outline,
//                         keyboardType: TextInputType.number,
//                         hintText: "Approximate number of people involved",
//                         validator: (value) {
//                           if (value != null && value.isNotEmpty) {
//                             try {
//                               int num = int.parse(value);
//                               if (num < 0) return 'Enter valid number';
//                             } catch (e) {
//                               return 'Enter valid number';
//                             }
//                           }
//                           return null;
//                         },
//                       ),

//                       const SizedBox(height: 30),

//                       // Description
//                       _buildSectionHeader("Additional Information"),
//                       const SizedBox(height: 18),

//                       // Description
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             "Description (Optional)",
//                             style: TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w500,
//                               color: Colors.grey[700],
//                               height: 1.5,
//                             ),
//                           ),
//                           const SizedBox(height: 6),
//                           TextFormField(
//                             controller: descriptionController,
//                             maxLines: 4,
//                             decoration: InputDecoration(
//                               hintText: "Describe the situation, injuries, hazards, etc.",
//                               hintStyle: TextStyle(color: Colors.grey[500], fontSize: 14),
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(14),
//                                 borderSide: BorderSide(color: Colors.grey.shade300, width: 1.5),
//                               ),
//                               enabledBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(14),
//                                 borderSide: BorderSide(color: Colors.grey.shade300, width: 1.5),
//                               ),
//                               focusedBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(14),
//                                 borderSide: BorderSide(color: Colors.red.shade600, width: 2),
//                               ),
//                               filled: true,
//                               fillColor: Colors.white,
//                               contentPadding: const EdgeInsets.all(16),
//                             ),
//                             style: const TextStyle(fontSize: 15),
//                           ),
//                         ],
//                       ),

//                       // Important Note
//                       const SizedBox(height: 25),
//                       Container(
//                         width: double.infinity,
//                         padding: const EdgeInsets.all(16),
//                         decoration: BoxDecoration(
//                           color: Colors.amber.shade50,
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(color: Colors.amber.shade200),
//                         ),
//                         child: Row(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Icon(Icons.info_outline, size: 20, color: Colors.amber.shade800),
//                             const SizedBox(width: 12),
//                             Expanded(
//                               child: Text(
//                                 "Please provide accurate information. False reports may lead to legal consequences. Emergency services have been notified automatically.",
//                                 style: TextStyle(
//                                   color: Colors.grey[700],
//                                   fontSize: 13,
//                                   height: 1.5,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),

//                       // Submit Button
//                       const SizedBox(height: 35),
//                       _buildSubmitButton(),

//                       const SizedBox(height: 20),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildSectionHeader(String title) {
//     return Row(
//       children: [
//         Container(
//           width: 4,
//           height: 20,
//           decoration: BoxDecoration(
//             color: Colors.red.shade600,
//             borderRadius: BorderRadius.circular(2),
//           ),
//         ),
//         const SizedBox(width: 12),
//         Text(
//           title,
//           style: TextStyle(
//             fontSize: 19,
//             fontWeight: FontWeight.bold,
//             color: Colors.red.shade800,
//             letterSpacing: 0.3,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String label,
//     required IconData icon,
//     String? hintText,
//     TextInputType keyboardType = TextInputType.text,
//     String? Function(String?)? validator,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w500,
//             color: Colors.grey[700],
//             height: 1.5,
//           ),
//         ),
//         const SizedBox(height: 6),
//         TextFormField(
//           controller: controller,
//           keyboardType: keyboardType,
//           decoration: InputDecoration(
//             hintText: hintText,
//             hintStyle: TextStyle(color: Colors.grey[500], fontSize: 14),
//             prefixIcon: Icon(icon, color: Colors.red.shade600, size: 22),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(14),
//               borderSide: BorderSide(color: Colors.grey.shade300, width: 1.5),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(14),
//               borderSide: BorderSide(color: Colors.grey.shade300, width: 1.5),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(14),
//               borderSide: BorderSide(color: Colors.red.shade600, width: 2),
//             ),
//             errorBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(14),
//               borderSide: BorderSide(color: Colors.red.shade400, width: 1.5),
//             ),
//             focusedErrorBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(14),
//               borderSide: BorderSide(color: Colors.red.shade600, width: 2),
//             ),
//             filled: true,
//             fillColor: Colors.white,
//             contentPadding: const EdgeInsets.symmetric(vertical: 17, horizontal: 20),
//             isDense: true,
//           ),
//           validator: validator,
//           style: const TextStyle(fontSize: 15),
//         ),
//       ],
//     );
//   }

//   Widget _buildSubmitButton() {
//     return SizedBox(
//       width: double.infinity,
//       height: 58,
//       child: ElevatedButton(
//         onPressed: isSubmitting ? null : _submitAlert,
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Colors.red.shade600,
//           foregroundColor: Colors.white,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           elevation: 5,
//           shadowColor: Colors.red.withOpacity(0.4),
//           padding: const EdgeInsets.symmetric(vertical: 16),
//         ),
//         child: isSubmitting
//             ? SizedBox(
//                 height: 26,
//                 width: 26,
//                 child: CircularProgressIndicator(
//                   color: Colors.white,
//                   strokeWidth: 2.5,
//                 ),
//               )
//             : Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(isUrgent ? Icons.flash_on : Icons.report_rounded, 
//                       size: 24, color: Colors.white),
//                   const SizedBox(width: 12),
//                   Text(
//                     isUrgent ? "SEND URGENT REPORT" : "SUBMIT EMERGENCY REPORT",
//                     style: const TextStyle(
//                       fontSize: 17,
//                       fontWeight: FontWeight.w600,
//                       letterSpacing: 0.3,
//                     ),
//                   ),
//                 ],
//               ),
//       ),
//     );
//   }

//   Future<void> _submitAlert() async {
//     if (!_formKey.currentState!.validate()) {
//       return;
//     }

//     setState(() => isSubmitting = true);
    
//     // Simulate API call
//     await Future.delayed(const Duration(seconds: 2));
    
//     setState(() => isSubmitting = false);

//     // Show success dialog
//     _showSuccessDialog();
//   }

//   void _showSuccessDialog() {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => AlertDialog(
//         backgroundColor: Colors.white,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(20),
//         ),
//         title: Column(
//           children: [
//             Container(
//               width: 70,
//               height: 70,
//               decoration: BoxDecoration(
//                 color: Colors.green.shade100,
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 Icons.check_circle,
//                 size: 50,
//                 color: Colors.green.shade600,
//               ),
//             ),
//             const SizedBox(height: 16),
//             Text(
//               isUrgent ? "URGENT REPORT SUBMITTED!" : "Report Submitted",
//               style: TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//                 color: isUrgent ? Colors.red.shade700 : Colors.green.shade700,
//               ),
//               textAlign: TextAlign.center,
//             ),
//           ],
//         ),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(
//               isUrgent 
//                 ? "Emergency services have been alerted with highest priority. Help is on the way!"
//                 : "Your emergency report has been submitted successfully. Authorities will respond shortly.",
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontSize: 15,
//                 color: Colors.grey[700],
//                 height: 1.5,
//               ),
//             ),
//             const SizedBox(height: 5),
//             if (isUrgent) ...[
//               const SizedBox(height: 10),
//               Container(
//                 padding: const EdgeInsets.all(12),
//                 decoration: BoxDecoration(
//                   color: Colors.red.shade50,
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(color: Colors.red.shade100),
//                 ),
//                 child: Row(
//                   children: [
//                     Icon(Icons.warning_amber, color: Colors.red.shade700, size: 20),
//                     const SizedBox(width: 10),
//                     Expanded(
//                       child: Text(
//                         "Please stay in a safe location until help arrives",
//                         style: TextStyle(
//                           color: Colors.red.shade700,
//                           fontSize: 13,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//               _clearForm();
//             },
//             child: const Text(
//               "OK",
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   void _clearForm() {
//     typeController.clear();
//     locationController.clear();
//     descriptionController.clear();
//     phoneController.clear();
//     affectedPeopleController.clear();
//     setState(() {
//       selectedSeverity = null;
//       selectedEmergencyType = null;
//       isUrgent = false;
//     });
//   }
// }




import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class EmergencyReportingPage extends StatefulWidget {
  const EmergencyReportingPage({super.key});

  @override
  State<EmergencyReportingPage> createState() => _EmergencyReportingPageState();
}

class _EmergencyReportingPageState extends State<EmergencyReportingPage> {
  final TextEditingController typeController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController affectedPeopleController = TextEditingController();
  
  bool isSubmitting = false;
  String? selectedSeverity;
  String? selectedEmergencyType;
  bool isUrgent = false;
  int? affectedPeopleCount;
  
  final List<String> severityLevels = ['Low', 'Medium', 'High', 'Critical'];
  final List<String> emergencyTypes = [
    'Medical Emergency',
    'Fire',
    'Traffic Accident',
    'Natural Disaster',
    'Crime in Progress',
    'Missing Person',
    'Structural Collapse',
    'Hazardous Material',
    'Water Emergency',
    'Electrical Hazard',
    'Other'
  ];

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // Header
          SliverAppBar(
            expandedHeight: 160,
            collapsedHeight: 80,
            floating: true,
            pinned: true,
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.white,
            leading: Padding(
              padding: const EdgeInsets.only(left: 8),
              child: IconButton(
                icon: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 20,
                    color: Color(0xFFDC2626),
                  ),
                ),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 60, bottom: 16),
              expandedTitleScale: 1,
              title: Container(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  "Emergency Report",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade900,
                  ),
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.red.shade50,
                      Colors.white,
                    ],
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Color(0xFFEF4444),
                              Color(0xFFDC2626),
                            ],
                          ),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.red.withOpacity(0.3),
                              blurRadius: 20,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Iconsax.warning_2,
                          size: 40,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  // Emergency Alert Banner
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Color(0xFFFEF2F2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Color(0xFFFECACA)),
                    ),
                    child: Row(
                      children: [
                        Icon(Iconsax.warning_2, size: 28, color: Color(0xFFDC2626)),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Emergency Alert System",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF991B1B),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                "This report will be sent to emergency services and nearby volunteers",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF92400E),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Emergency Type Section
                        _buildSectionHeader(
                          icon: Iconsax.category,
                          title: "Emergency Type",
                          subtitle: "Select the type of emergency you're reporting",
                        ),
                        const SizedBox(height: 16),

                        // Emergency Type Grid
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: emergencyTypes.map((type) {
                            final isSelected = selectedEmergencyType == type;
                            final icon = _getEmergencyTypeIcon(type);
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedEmergencyType = type;
                                });
                              },
                              child: Container(
                                width: (MediaQuery.of(context).size.width - 72) / 2,
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? Color(0xFFFEE2E2)
                                      : Color(0xFFF9FAFB),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: isSelected
                                        ? Color(0xFFDC2626)
                                        : Colors.transparent,
                                    width: 2,
                                  ),
                                  boxShadow: isSelected
                                      ? [
                                          BoxShadow(
                                            color: Colors.red.withOpacity(0.1),
                                            blurRadius: 10,
                                            offset: const Offset(0, 4),
                                          ),
                                        ]
                                      : null,
                                ),
                                child: Row(
                                  children: [
                                    Icon(icon, size: 24, color: isSelected
                                        ? Color(0xFFDC2626)
                                        : Color(0xFF6B7280)),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        type,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: isSelected
                                              ? FontWeight.w600
                                              : FontWeight.normal,
                                          color: isSelected
                                              ? Color(0xFFDC2626)
                                              : Color(0xFF374151),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),

                        const SizedBox(height: 32),

                        // Severity Section
                        _buildSectionHeader(
                          icon: Iconsax.activity,
                          title: "Severity Level",
                          subtitle: "How severe is this emergency?",
                        ),
                        const SizedBox(height: 16),

                        // Severity Indicators
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Color(0xFFF9FAFB),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: severityLevels.asMap().entries.map((entry) {
                              final index = entry.key;
                              final level = entry.value;
                              final isSelected = selectedSeverity == level;
                              final colors = [
                                Color(0xFF10B981), // Low - Green
                                Color(0xFFF59E0B), // Medium - Orange
                                Color(0xFFEF4444), // High - Red
                                Color(0xFF991B1B), // Critical - Dark Red
                              ];
                              
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedSeverity = level;
                                    if (index >= 2) isUrgent = true;
                                  });
                                },
                                child: Container(
                                  margin: const EdgeInsets.only(bottom: 12),
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? colors[index].withOpacity(0.1)
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: isSelected
                                          ? colors[index]
                                          : Colors.grey.shade200,
                                      width: isSelected ? 2 : 1,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 12,
                                        height: 12,
                                        decoration: BoxDecoration(
                                          color: colors[index],
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: Text(
                                          level,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: colors[index],
                                          ),
                                        ),
                                      ),
                                      if (isSelected)
                                        Icon(Iconsax.tick_circle,
                                            size: 20, color: colors[index]),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),

                        const SizedBox(height: 32),

                        // Urgent Toggle
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: isUrgent
                                ? Color(0xFFFEF3C7)
                                : Color(0xFFF9FAFB),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isUrgent
                                  ? Color(0xFFF59E0B)
                                  : Colors.grey.shade200,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                isUrgent
                                    ? Iconsax.flash_circle
                                    : Iconsax.clock,
                                size: 28,
                                color: isUrgent
                                    ? Color(0xFFD97706)
                                    : Color(0xFF6B7280),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      isUrgent
                                          ? "Urgent Emergency"
                                          : "Standard Emergency",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: isUrgent
                                            ? Color(0xFF92400E)
                                            : Color(0xFF374151),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      isUrgent
                                          ? "Requires immediate response from all available services"
                                          : "Will be processed based on severity level",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: isUrgent
                                            ? Color(0xFF92400E)
                                            : Color(0xFF6B7280),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Switch(
                                value: isUrgent,
                                onChanged: (value) {
                                  setState(() {
                                    isUrgent = value;
                                    if (value && selectedSeverity == null) {
                                      selectedSeverity = 'Critical';
                                    }
                                  });
                                },
                                activeColor: Color(0xFFDC2626),
                                activeTrackColor: Color(0xFFFCA5A5),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 32),

                        // Location Details
                        _buildSectionHeader(
                          icon: Iconsax.location,
                          title: "Location Details",
                          subtitle: "Where is the emergency happening?",
                        ),
                        const SizedBox(height: 16),

                        _buildModernTextField(
                          controller: locationController,
                          label: "Emergency Location",
                          icon: Iconsax.location,
                          hintText: "Address, landmark, or GPS coordinates",
                          isRequired: true,
                        ),

                        const SizedBox(height: 16),

                        // Contact Information
                        _buildModernTextField(
                          controller: phoneController,
                          label: "Your Contact Number",
                          icon: Iconsax.call,
                          hintText: "Phone number for emergency contact",
                          keyboardType: TextInputType.phone,
                          isRequired: true,
                        ),

                        const SizedBox(height: 16),

                        // Affected People
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Color(0xFFF9FAFB),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Number of People Affected",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF374151),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  _buildPeopleCounterButton(
                                    icon: Iconsax.minus,
                                    onPressed: () {
                                      if (affectedPeopleCount != null &&
                                          affectedPeopleCount! > 0) {
                                        setState(() {
                                          affectedPeopleCount =
                                              affectedPeopleCount! - 1;
                                        });
                                      }
                                    },
                                  ),
                                  Expanded(
                                    child: Center(
                                      child: Text(
                                        affectedPeopleCount == null
                                            ? "Not specified"
                                            : affectedPeopleCount == 0
                                                ? "None"
                                                : "$affectedPeopleCount people",
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: affectedPeopleCount == null
                                              ? Color(0xFF9CA3AF)
                                              : Color(0xFF374151),
                                        ),
                                      ),
                                    ),
                                  ),
                                  _buildPeopleCounterButton(
                                    icon: Iconsax.add,
                                    onPressed: () {
                                      setState(() {
                                        if (affectedPeopleCount == null) {
                                          affectedPeopleCount = 1;
                                        } else {
                                          affectedPeopleCount =
                                              affectedPeopleCount! + 1;
                                        }
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 32),

                        // Description
                        _buildSectionHeader(
                          icon: Iconsax.document_text,
                          title: "Additional Details",
                          subtitle: "Provide more information about the emergency",
                        ),
                        const SizedBox(height: 16),

                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Color(0xFFF9FAFB),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: TextFormField(
                            controller: descriptionController,
                            maxLines: 4,
                            decoration: InputDecoration(
                              hintText: "Describe the situation, injuries, hazards, immediate needs...",
                              hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
                              border: InputBorder.none,
                            ),
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFF374151),
                            ),
                          ),
                        ),

                        const SizedBox(height: 32),

                        // Emergency Contacts Quick Access
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFFF0F9FF),
                                Color(0xFFE0F2FE),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Color(0xFFBAE6FD)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Iconsax.call_calling, size: 24, color: Color(0xFF0EA5E9)),
                                  const SizedBox(width: 12),
                                  Text(
                                    "Direct Emergency Numbers",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF0369A1),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Wrap(
                                spacing: 12,
                                runSpacing: 12,
                                children: [
                                  _buildEmergencyContact(
                                    number: "112",
                                    service: "Emergency",
                                    color: Color(0xFFDC2626),
                                  ),
                                  _buildEmergencyContact(
                                    number: "108",
                                    service: "Ambulance",
                                    color: Color(0xFF10B981),
                                  ),
                                  _buildEmergencyContact(
                                    number: "101",
                                    service: "Fire",
                                    color: Color(0xFFF59E0B),
                                  ),
                                  _buildEmergencyContact(
                                    number: "100",
                                    service: "Police",
                                    color: Color(0xFF3B82F6),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 40),

                        // Submit Button
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: isUrgent
                                  ? [
                                      Color(0xFFEF4444),
                                      Color(0xFFDC2626),
                                    ]
                                  : [
                                      Color(0xFF3B82F6),
                                      Color(0xFF1D4ED8),
                                    ],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: (isUrgent ? Color(0xFFEF4444) : Color(0xFF3B82F6))
                                    .withOpacity(0.3),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Icon(
                                isUrgent
                                    ? Iconsax.flash_circle
                                    : Iconsax.shield_tick,
                                size: 48,
                                color: Colors.white,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                isUrgent
                                    ? "SEND URGENT EMERGENCY REPORT"
                                    : "SUBMIT EMERGENCY REPORT",
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                isUrgent
                                    ? "This will alert all emergency services immediately"
                                    : "Emergency services will be notified",
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.9),
                                  fontSize: 14,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 20),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: isSubmitting ? null : _submitAlert,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    foregroundColor: isUrgent
                                        ? Color(0xFFDC2626)
                                        : Color(0xFF3B82F6),
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 18,
                                      horizontal: 24,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    elevation: 0,
                                  ),
                                  child: isSubmitting
                                      ? SizedBox(
                                          width: 24,
                                          height: 24,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor: AlwaysStoppedAnimation<Color>(
                                              isUrgent
                                                  ? Color(0xFFDC2626)
                                                  : Color(0xFF3B82F6),
                                            ),
                                          ),
                                        )
                                      : Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(Iconsax.send_2, size: 22),
                                            const SizedBox(width: 12),
                                            Text(
                                              isUrgent
                                                  ? "SEND URGENT ALERT"
                                                  : "SUBMIT REPORT",
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                "By submitting, you confirm this is a genuine emergency",
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.8),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader({required IconData icon, required String title, required String subtitle}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 24, color: Color(0xFF6B7280)),
            const SizedBox(width: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: 14,
            color: Color(0xFF6B7280),
          ),
        ),
      ],
    );
  }

  Widget _buildModernTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String hintText,
    bool isRequired = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(16),
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label + (isRequired ? " *" : ""),
          labelStyle: TextStyle(
            color: Color(0xFF6B7280),
            fontWeight: FontWeight.w500,
          ),
          hintText: hintText,
          hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
          prefixIcon: Icon(icon, color: Color(0xFF6B7280)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: Color(0xFF3B82F6),
              width: 2,
            ),
          ),
          filled: true,
          fillColor: Colors.transparent,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 18,
          ),
        ),
        style: TextStyle(
          fontSize: 16,
          color: Color(0xFF374151),
        ),
        validator: isRequired
            ? (value) {
                if (value == null || value.isEmpty) {
                  return 'This field is required';
                }
                return null;
              }
            : null,
      ),
    );
  }

  Widget _buildPeopleCounterButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IconButton(
        icon: Icon(icon, size: 20, color: Color(0xFF6B7280)),
        onPressed: onPressed,
        padding: EdgeInsets.zero,
      ),
    );
  }

  Widget _buildEmergencyContact({
    required String number,
    required String service,
    required Color color,
  }) {
    return GestureDetector(
      onTap: () {
        // Call emergency number
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Text(
              number,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              service,
              style: TextStyle(
                fontSize: 12,
                color: color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getEmergencyTypeIcon(String type) {
    switch (type) {
      case 'Medical Emergency':
        return Iconsax.health;
      case 'Fire':
        return Iconsax.like;
      case 'Traffic Accident':
        return Iconsax.car;
      case 'Natural Disaster':
        return Iconsax.global;
      case 'Crime in Progress':
        return Iconsax.shield_cross;
      case 'Missing Person':
        return Iconsax.profile_2user;
      case 'Structural Collapse':
        return Iconsax.building;
      case 'Hazardous Material':
        return Iconsax.danger;
      case 'Water Emergency':
        return Iconsax.drop;
      case 'Electrical Hazard':
        return Iconsax.flash;
      default:
        return Iconsax.warning_2;
    }
  }

  Future<void> _submitAlert() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => isSubmitting = true);
    
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    
    setState(() => isSubmitting = false);

    // Show success dialog
    _showSuccessDialog();
  }

  void _showSuccessDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(32),
              topRight: Radius.circular(32),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 40,
                spreadRadius: 0,
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isUrgent
                          ? [
                              Color(0xFF10B981),
                              Color(0xFF34D399),
                            ]
                          : [
                              Color(0xFF3B82F6),
                              Color(0xFF60A5FA),
                            ],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: (isUrgent ? Color(0xFF10B981) : Color(0xFF3B82F6))
                            .withOpacity(0.3),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  child: Icon(
                    Iconsax.tick_circle,
                    size: 50,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  isUrgent
                      ? "🚨 Emergency Alert Sent!"
                      : "✅ Report Submitted",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  isUrgent
                      ? "All emergency services have been alerted. First responders are on their way to your location."
                      : "Your emergency report has been received. Authorities will respond based on severity level.",
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF6B7280),
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF3B82F6),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      "RETURN TO SAFETY",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _clearForm();
                  },
                  child: const Text(
                    "Report Another Emergency",
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _clearForm() {
    typeController.clear();
    locationController.clear();
    descriptionController.clear();
    phoneController.clear();
    affectedPeopleController.clear();
    setState(() {
      selectedSeverity = null;
      selectedEmergencyType = null;
      isUrgent = false;
      affectedPeopleCount = null;
    });
  }
}