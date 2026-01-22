// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:vitasafe/login_api.dart';
// import 'package:vitasafe/reg_api.dart';

// class BedBookPage extends StatefulWidget {
//   final int bedId;

//   const BedBookPage({super.key, required this.bedId});

//   @override
//   State<BedBookPage> createState() => _BedBookPageState();
// }

// class _BedBookPageState extends State<BedBookPage> {
//   DateTime? selectedDate;
//   bool isSubmitting = false;

//   // int lid = 2; // <-- replace with logged-in user's login ID

//   Future<void> pickDate() async {
//     DateTime? date = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime.now(),
//       lastDate: DateTime(2035),
//     );

//     if (date != null) {
//       setState(() => selectedDate = date);
//     }
//   }

//   Future<void> bookBed() async {
//     if (selectedDate == null) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text("Please select a date")));
//       return;
//     }

//     setState(() => isSubmitting = true);

//     try {
//       final formattedDate = selectedDate!.toIso8601String().split("T")[0];

//       final response = await Dio().post(
//         "$baseurl/bedbooking/$lid",
//         data: {
//           "BED": widget.bedId,
//           "date": formattedDate,
//         },
//       );

//       if (response.statusCode == 200) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Bed Booked Successfully")),
//         );
//         Navigator.pop(context); // go back
//       }
//     } catch (e) {
//       print("Error booking bed: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Booking Failed")),
//       );
//     }

//     setState(() => isSubmitting = false);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Book Bed"),
//         backgroundColor: Colors.blueAccent,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             // Date Picker
//             ListTile(
//               leading: const Icon(Icons.calendar_month, color: Colors.redAccent),
//               title: Text(
//                 selectedDate == null
//                     ? "Select Date"
//                     : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
//               ),
//               onTap: pickDate,
//             ),

//             const SizedBox(height: 20),

//             ElevatedButton(
//               onPressed: isSubmitting ? null : bookBed,
//               child: isSubmitting
//                   ? CircularProgressIndicator(color: Colors.white)
//                   : const Text("BOOK BED"),
//             ),
//           ],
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
import 'package:intl/intl.dart';

class BedBookPage extends StatefulWidget {
  final int bedId;
  final String? bedNumber;
  final String? hospitalName;
  final String? bedType;

  const BedBookPage({
    super.key,
    required this.bedId,
    this.bedNumber,
    this.hospitalName,
    this.bedType, required String wardName,
  });

  @override
  State<BedBookPage> createState() => _BedBookPageState();
}

class _BedBookPageState extends State<BedBookPage> {
  DateTime? selectedDate;
  bool isSubmitting = false;
  // int lid = 2; // <-- replace with logged-in user's login ID

  Future<void> pickDate() async {
    final DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            primaryColor: Color(0xFF4F46E5),
            colorScheme: ColorScheme.light(
              primary: Color(0xFF4F46E5),
              onPrimary: Colors.white,
            ),
            dialogBackgroundColor: Colors.white,
          ),
          child: child!,
        );
      },
    );

    if (date != null) {
      setState(() => selectedDate = date);
    }
  }

  Future<void> bookBed() async {
    if (selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please select a date"),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
      return;
    }

    setState(() => isSubmitting = true);

    try {
      final formattedDate = selectedDate!.toIso8601String().split("T")[0];

      final response = await Dio().post(
        "$baseurl/bedbooking/$lid",
        data: {
          "BED": widget.bedId,
          "date": formattedDate,
        },
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("✅ Bed Booked Successfully!"),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
        Navigator.pop(context); // go back
      }
    } catch (e) {
      print("Error booking bed: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("❌ Booking Failed. Please try again."),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    }

    setState(() => isSubmitting = false);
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
              Color(0xFF0EA5E9).withOpacity(0.1),
              Color(0xFF3B82F6).withOpacity(0.05),
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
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
                              "Book Hospital Bed",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1F2937),
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "Reserve your bed for medical treatment",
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
            
                // Bed Information Card
                Padding(
                  padding: EdgeInsets.all(20),
                  child: Card(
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
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: Color(0xFFE0F2FE),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Icon(
                              Iconsax.hospital,
                              size: 40,
                              color: Color(0xFF0EA5E9),
                            ),
                          ),
                          SizedBox(height: 16),
                          Text(
                            "Bed Details",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                          SizedBox(height: 8),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Color(0xFFF0F9FF),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              widget.bedNumber ?? "Bed #${widget.bedId}",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF0EA5E9),
                              ),
                            ),
                          ),
                          SizedBox(height: 16),
                          if (widget.hospitalName != null)
                            Container(
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Color(0xFFF8FAFC),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  Icon(Iconsax.building, size: 20, color: Color(0xFF6B7280)),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Hospital",
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Color(0xFF6B7280),
                                          ),
                                        ),
                                        Text(
                                          widget.hospitalName!,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xFF1F2937),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          if (widget.bedType != null) ...[
                            SizedBox(height: 12),
                            Container(
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Color(0xFFF8FAFC),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  Icon(Iconsax.category, size: 20, color: Color(0xFF6B7280)),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Bed Type",
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Color(0xFF6B7280),
                                          ),
                                        ),
                                        Text(
                                          widget.bedType!,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xFF1F2937),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
            
                // Date Selection Card
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Card(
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
                              Icon(Iconsax.calendar_1, color: Color(0xFF0EA5E9), size: 24),
                              SizedBox(width: 12),
                              Text(
                                "Select Date",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1F2937),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 14),
                          
                          // Selected Date Display
                          Container(
                            padding: EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: selectedDate == null 
                                  ? Color(0xFFF3F4F6) 
                                  : Color(0xFFE0F2FE),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: selectedDate == null 
                                    ? Colors.grey[300]!
                                    : Color(0xFF0EA5E9),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Booking Date",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Color(0xFF6B7280),
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      selectedDate == null
                                          ? "Not selected"
                                          : DateFormat('EEEE, MMMM d, yyyy').format(selectedDate!),
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: selectedDate == null
                                            ? Color(0xFF9CA3AF)
                                            : Color(0xFF0EA5E9),
                                      ),
                                    ),
                                  ],
                                ),
                                Icon(
                                  Iconsax.calendar,
                                  color: Color(0xFF0EA5E9),
                                  size: 24,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "Select the date for which you need the bed reservation",
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF6B7280),
                            ),
                          ),
                          SizedBox(height: 10),
                          
                          // Date Picker Button
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: pickDate,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF0EA5E9),
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 0,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Iconsax.calendar_add, size: 20),
                                  SizedBox(width: 8),
                                  Text(
                                    "CHOOSE DATE",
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
                ),
            
                // Important Information
                // Padding(
                //   padding: EdgeInsets.all(20),
                //   child: Container(
                //     padding: EdgeInsets.all(16),
                //     decoration: BoxDecoration(
                //       color: Color(0xFFFEF3C7),
                //       borderRadius: BorderRadius.circular(12),
                //       border: Border.all(color: Color(0xFFF59E0B)),
                //     ),
                //     child: Row(
                //       children: [
                //         Icon(Iconsax.info_circle, color: Color(0xFFD97706), size: 24),
                //         SizedBox(width: 12),
                //         Expanded(
                //           child: Column(
                //             crossAxisAlignment: CrossAxisAlignment.start,
                //             children: [
                //               Text(
                //                 "Important Information",
                //                 style: TextStyle(
                //                   fontWeight: FontWeight.w600,
                //                   color: Color(0xFF92400E),
                //                 ),
                //               ),
                //               SizedBox(height: 4),
                //               Text(
                //                 "• Bed availability is subject to confirmation\n• Bring your ID and medical documents\n• Contact hospital for admission procedures",
                //                 style: TextStyle(
                //                   color: Color(0xFF92400E),
                //                   fontSize: 12,
                //                 ),
                //               ),
                //             ],
                //           ),
                //         ),
                //       ],
                //     ),
                //   ),
                // ),
            
                // Spacer(),
            
                // Book Now Button
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 20,
                        offset: Offset(0, -5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: isSubmitting ? null : bookBed,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF10B981),
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                            shadowColor: Color(0xFF10B981).withOpacity(0.3),
                          ),
                          child: isSubmitting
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
                                    Icon(Iconsax.reserve, size: 22),
                                    SizedBox(width: 10),
                                    Text(
                                      "CONFIRM BOOKING",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        "By booking, you agree to hospital terms and conditions",
                        style: TextStyle(
                          color: Color(0xFF6B7280),
                          fontSize: 12,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}