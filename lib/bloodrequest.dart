// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:vitasafe/login_api.dart';
// import 'package:vitasafe/reg_api.dart';

// class BloodRequestForm extends StatefulWidget {
//   const BloodRequestForm({super.key});

//   @override
//   _BloodRequestFormState createState() => _BloodRequestFormState();
// }

// class _BloodRequestFormState extends State<BloodRequestForm> {
//   final _formKey = GlobalKey<FormState>();

//   String bloodGroup = 'A+';
//   bool availability = true;
//   String volunteerId = '';
//   String volunteerName = '';

//   final List<String> bloodGroups = [
//     'A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'
//   ];

//   final Dio dio = Dio(
   
//   );

//   /// 🔴 Submit API Call
//   Future<void> submitBloodRequest() async {
//     try {
  

//       final response = await dio.post(
//         "$baseurl/BloodDonation/$lid",
//         data: {
//           "Bloodgroup": bloodGroup,
          
//         },
//       );

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Blood Request Submitted")),
//       );

//       print("Response: ${response.data}");
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Submission Failed")),
//       );
//       print("Error: $e");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Blood Request')),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: ListView(
//             children: [

//               /// Volunteer Name (UI only)
//               // TextFormField(
//               //   decoration: InputDecoration(labelText: 'Volunteer Name'),
//               //   onSaved: (value) => volunteerName = value!,
//               //   validator: (value) =>
//               //       value!.isEmpty ? 'Enter volunteer name' : null,
//               // ),

//               // /// Volunteer ID
//               // TextFormField(
//               //   decoration: InputDecoration(labelText: 'Volunteer ID'),
//               //   keyboardType: TextInputType.number,
//               //   onSaved: (value) => volunteerId = value!,
//               //   validator: (value) =>
//               //       value!.isEmpty ? 'Enter volunteer ID' : null,
//               // ),

//               /// Blood Group
//               DropdownButtonFormField(
//                 decoration: InputDecoration(labelText: 'Blood Group'),
//                 initialValue: bloodGroup,
//                 items: bloodGroups.map((group) {
//                   return DropdownMenuItem(
//                     value: group,
//                     child: Text(group),
//                   );
//                 }).toList(),
//                 onChanged: (value) {
//                   setState(() {
//                     bloodGroup = value.toString();
//                   });
//                 },
//               ),

//               /// Availability
//               // SwitchListTile(
//               //   title: Text('Available to Donate'),
//               //   value: availability,
//               //   onChanged: (value) {
//               //     setState(() {
//               //       availability = value;
//               //     });
//               //   },
//               // ),

//               SizedBox(height: 20),

//               /// Submit
//               ElevatedButton(
//                 child: Text('Submit Request'),
//                 onPressed: () {
//                   if (_formKey.currentState!.validate()) {
//                     _formKey.currentState!.save();
//                     submitBloodRequest();
//                   }
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:vitasafe/login_api.dart';
import 'package:vitasafe/reg_api.dart';
import 'package:iconsax/iconsax.dart';

class BloodRequestForm extends StatefulWidget {
  const BloodRequestForm({super.key});

  @override
  _BloodRequestFormState createState() => _BloodRequestFormState();
}

class _BloodRequestFormState extends State<BloodRequestForm> {
  final _formKey = GlobalKey<FormState>();
  bool _isSubmitting = false;
  
  String bloodGroup = 'A+';
  final List<String> bloodGroups = [
    'A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'
  ];

  final Dio dio = Dio();

  /// 🔴 Submit API Call
  Future<void> submitBloodRequest() async {
    if (!_formKey.currentState!.validate()) return;
    
    setState(() => _isSubmitting = true);

    try {
      final response = await dio.post(
        "$baseurl/BloodDonation/$lid",
        data: {
          "Bloodgroup": bloodGroup,
        },
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Iconsax.tick_circle, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text("✅ Blood request submitted successfully!"),
              ],
            ),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
        
        // Clear form after successful submission
        Future.delayed(Duration(seconds: 2), () {
          Navigator.pop(context);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Iconsax.close_circle, color: Colors.white, size: 20),
              SizedBox(width: 8),
              Text("❌ Submission failed. Please try again."),
            ],
          ),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
      print("Error: $e");
    } finally {
      setState(() => _isSubmitting = false);
    }
  }

  Widget _buildBloodGroupOption(String group, Color color) {
    final isSelected = bloodGroup == group;
    
    return GestureDetector(
      onTap: () {
        setState(() => bloodGroup = group);
      },
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.2) : Color(0xFFF3F4F6),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? color : Colors.transparent,
            width: isSelected ? 2 : 0,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Iconsax.blend,
              size: 24,
              color: isSelected ? color : Color(0xFF6B7280),
            ),
            SizedBox(height: 8),
            Text(
              group,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? color : Color(0xFF1F2937),
              ),
            ),
          ],
        ),
      ),
    );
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
              Color(0xFFEF4444).withOpacity(0.1),
              Color(0xFFDC2626).withOpacity(0.05),
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: Form(
            key: _formKey,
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
                        icon: Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFFDC2626)),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Request Blood",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1F2937),
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "Urgent blood donation request",
                              style: TextStyle(
                                color: Color(0xFF6B7280),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      children: [
                        // Hero Section
                        Container(
                          padding: EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFFFEE2E2),
                                Color(0xFFFECACA),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Color(0xFFFCA5A5)),
                          ),
                          child: Column(
                            children: [
                              Container(
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 10,
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  Iconsax.blend,
                                  size: 40,
                                  color: Color(0xFFDC2626),
                                ),
                              ),
                              SizedBox(height: 16),
                              Text(
                                "Your Request Saves Lives",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF991B1B),
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                "By submitting this request, you're connecting with nearby blood donors who can provide life-saving help.",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFF92400E),
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 32),

                        // Blood Group Selection
                        Container(
                          padding: EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.grey[200]!),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 20,
                                offset: Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Iconsax.blend, color: Color(0xFFDC2626), size: 24),
                                  SizedBox(width: 12),
                                  Text(
                                    "Select Your Blood Group",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF1F2937),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 8),
                              Text(
                                "Choose the blood group you need for donation",
                                style: TextStyle(
                                  color: Color(0xFF6B7280),
                                ),
                              ),
                              SizedBox(height: 24),

                              // Blood Group Grid
                              GridView.count(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                crossAxisCount: 4,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                childAspectRatio: 0.85,
                                children: [
                                  _buildBloodGroupOption('A+', Color(0xFFDC2626)),
                                  _buildBloodGroupOption('A-', Color(0xFFDC2626)),
                                  _buildBloodGroupOption('B+', Color(0xFFDC2626)),
                                  _buildBloodGroupOption('B-', Color(0xFFDC2626)),
                                  _buildBloodGroupOption('AB+', Color(0xFFDC2626)),
                                  _buildBloodGroupOption('AB-', Color(0xFFDC2626)),
                                  _buildBloodGroupOption('O+', Color(0xFFDC2626)),
                                  _buildBloodGroupOption('O-', Color(0xFFDC2626)),
                                ],
                              ),

                              SizedBox(height: 16),
                              
                              // Selected Blood Group Display
                              Container(
                                padding: EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Color(0xFFFEF2F2),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: Color(0xFFFECACA)),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Iconsax.blend, color: Color(0xFFDC2626)),
                                    SizedBox(width: 12),
                                    Text(
                                      "Selected Blood Group:",
                                      style: TextStyle(
                                        color: Color(0xFF991B1B),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Container(
                                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: Color(0xFFDC2626),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        bloodGroup,
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 24),

                        // Important Information
                        Container(
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Color(0xFFF0F9FF),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Color(0xFFE0F2FE)),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Iconsax.info_circle, color: Color(0xFF0EA5E9), size: 24),
                              SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Important Information",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF0369A1),
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        _buildBulletPoint("Your request will be visible to all nearby volunteers"),
                                        _buildBulletPoint("Volunteers will contact you directly"),
                                        _buildBulletPoint("Please ensure your contact information is up-to-date"),
                                        _buildBulletPoint("Emergency cases are prioritized"),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 40),

                        // Submit Button
                        Container(
                          padding: EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFFEF4444),
                                Color(0xFFDC2626),
                              ],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFFEF4444).withOpacity(0.3),
                                blurRadius: 20,
                                offset: Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Icon(
                                Iconsax.heart,
                                size: 40,
                                color: Colors.white,
                              ),
                              SizedBox(height: 16),
                              Text(
                                "SEND BLOOD REQUEST",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  letterSpacing: 1,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                "This will notify all nearby blood donors",
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.9),
                                  fontSize: 14,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: 20),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: _isSubmitting ? null : submitBloodRequest,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    foregroundColor: Color(0xFFDC2626),
                                    padding: EdgeInsets.symmetric(vertical: 18),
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
                                            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFDC2626)),
                                          ),
                                        )
                                      : Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(Iconsax.send_2, size: 22),
                                            SizedBox(width: 10),
                                            Text(
                                              "REQUEST BLOOD DONATION",
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                "Use only in case of genuine need",
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.8),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: Color(0xFF0EA5E9),
                shape: BoxShape.circle,
              ),
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: Color(0xFF4B5563),
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}