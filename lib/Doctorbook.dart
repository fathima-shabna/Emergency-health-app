// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:vitasafe/login_api.dart';
// import 'package:vitasafe/reg_api.dart';

// class DoctorBookingPage extends StatefulWidget {
//   final int doctorId;
//   final String doctorName;
//   final String specialization;

//   const DoctorBookingPage({
//     super.key,
//     required this.doctorId,
//     required this.doctorName,
//     required this.specialization,
//   });

//   @override
//   State<DoctorBookingPage> createState() => _DoctorBookingPageState();
// }

// class _DoctorBookingPageState extends State<DoctorBookingPage> {
//   DateTime? selectedDate;
//   TimeOfDay? selectedTime;
//   bool isSubmitting = false;

//   Future<void> pickDate() async {
//     DateTime? date = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime.now(),
//       lastDate: DateTime(2030),
//     );

//     if (date != null) {
//       setState(() => selectedDate = date);
//     }
//   }

//   Future<void> pickTime() async {
//     TimeOfDay? time = await showTimePicker(
//       context: context,
//       initialTime: TimeOfDay.now(),
//     );

//     if (time != null) {
//       setState(() => selectedTime = time);
//     }
//   }

//   Future<void> bookAppointment() async {
//     if (selectedDate == null || selectedTime == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please select date and time")),
//       );
//       return;
//     }

//     setState(() => isSubmitting = true);

//     try {
//       final response = await Dio().post(
//         "$baseurl/Doctor_book/$lid",
//         data: {
//           "DOCID": widget.doctorId,
//           "Date": selectedDate.toString().split(" ")[0],
//           // "Time": selectedTime!.format(context),
//         },
//       );

//       if (response.statusCode == 200 || response.statusCode ==201) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Appointment Booked Successfully!")),
//         );
//         Navigator.pop(context);
//       }
//     } catch (e) {
//       debugPrint("Booking error: $e");
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text("Booking failed")));
//     }

//     setState(() => isSubmitting = false);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Book Appointment"),
//         backgroundColor: Colors.redAccent,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Doctor Header
//             Text(
//               widget.doctorName,
//               style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//             ),
//             Text(
//               widget.specialization,
//               style: const TextStyle(fontSize: 16, color: Colors.grey),
//             ),
//             const SizedBox(height: 20),

//             // Date Picker
//             ListTile(
//               leading: const Icon(
//                 Icons.calendar_month,
//                 color: Colors.redAccent,
//               ),
//               title: Text(
//                 selectedDate == null
//                     ? "Select Date"
//                     : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
//               ),
//               onTap: pickDate,
//             ),

//             //  Time Picker
//             ListTile(
//               leading: const Icon(Icons.access_time, color: Colors.redAccent),
//               title: Text(
//                 selectedTime == null
//                     ? "Select Time"
//                     : selectedTime!.format(context),
//               ),
//               onTap: pickTime,
//             ),

//             const SizedBox(height: 30),

//             // Submit Button
//             Center(
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.redAccent,
//                   padding: const EdgeInsets.symmetric(
//                     vertical: 12,
//                     horizontal: 30,
//                   ),
//                 ),
//                 onPressed: isSubmitting ? null : bookAppointment,
//                 child: isSubmitting
//                     ? const CircularProgressIndicator(color: Colors.white)
//                     : const Text(
//                         "Book Appointment",
//                         style: TextStyle(color: Colors.white, fontSize: 18),
//                       ),
//               ),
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

class DoctorBookingPage extends StatefulWidget {
  final int doctorId;
  final String doctorName;
  final String specialization;
  final String? doctorImage;
  final String? hospitalName;
  final String? experience;
  final String? rating;

  const DoctorBookingPage({
    super.key,
    required this.doctorId,
    required this.doctorName,
    required this.specialization,
    this.doctorImage,
    this.hospitalName,
    this.experience,
    this.rating,
  });

  @override
  State<DoctorBookingPage> createState() => _DoctorBookingPageState();
}

class _DoctorBookingPageState extends State<DoctorBookingPage> {
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  bool isSubmitting = false;
  String? selectedSlot;

  final List<String> timeSlots = [
    '09:00 AM', '10:00 AM', '11:00 AM', '12:00 PM',
    '02:00 PM', '03:00 PM', '04:00 PM', '05:00 PM',
    '06:00 PM', '07:00 PM', '08:00 PM'
  ];

  Future<void> pickDate() async {
    final DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            primaryColor: Color(0xFF0EA5E9),
            colorScheme: ColorScheme.light(
              primary: Color(0xFF0EA5E9),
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
      setState(() => selectedSlot = null); // Reset time slot when date changes
    }
  }

  Future<void> pickTime() async {
    final TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            primaryColor: Color(0xFF0EA5E9),
            colorScheme: ColorScheme.light(
              primary: Color(0xFF0EA5E9),
              onPrimary: Colors.white,
            ),
            dialogBackgroundColor: Colors.white,
          ),
          child: child!,
        );
      },
    );

    if (time != null) {
      setState(() => selectedTime = time);
      // Convert TimeOfDay to string format and check if it's in our slots
      final timeStr = time.format(context);
      if (timeSlots.contains(timeStr)) {
        setState(() => selectedSlot = timeStr);
      }
    }
  }

  Future<void> bookAppointment() async {
    if (selectedDate == null || (selectedTime == null && selectedSlot == null)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please select date and time"),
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
      final timeToSend = selectedSlot ?? selectedTime!.format(context);
      
      final response = await Dio().post(
        "$baseurl/Doctor_book/$lid",
        data: {
          "DOCID": widget.doctorId,
          "Date": selectedDate.toString().split(" ")[0],
          "Time": timeToSend,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Iconsax.tick_circle, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text("✅ Appointment Booked Successfully!"),
              ],
            ),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      debugPrint("Booking error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Iconsax.close_circle, color: Colors.white, size: 20),
              SizedBox(width: 8),
              Text("❌ Booking failed. Please try again."),
            ],
          ),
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
                            "Book Appointment",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "Schedule your consultation",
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
                      // Doctor Profile Card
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
                            children: [
                              Container(
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  color: Color(0xFFE0F2FE),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Icon(
                                  Iconsax.profile_circle,
                                  size: 40,
                                  color: Color(0xFF0EA5E9),
                                ),
                              ),
                              SizedBox(height: 16),
                              Text(
                                "Dr. ${widget.doctorName}",
                                style: TextStyle(
                                  fontSize: 22,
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
                                  widget.specialization,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF0EA5E9),
                                  ),
                                ),
                              ),
                              SizedBox(height: 16),
                              if (widget.hospitalName != null || widget.experience != null || widget.rating != null)
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    if (widget.hospitalName != null)
                                      _buildDoctorInfo(
                                        icon: Iconsax.building,
                                        label: "Hospital",
                                        value: widget.hospitalName!,
                                      ),
                                    if (widget.experience != null)
                                      _buildDoctorInfo(
                                        icon: Iconsax.award,
                                        label: "Experience",
                                        value: "${widget.experience.toString()} years",
                                      ),
                                    if (widget.rating != null)
                                      _buildDoctorInfo(
                                        icon: Iconsax.star,
                                        label: "Rating",
                                        value: widget.rating!.toString(),
                                      ),
                                  ],
                                ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: 24),

                      // Date Selection Card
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
                              SizedBox(height: 16),
                              GestureDetector(
                                onTap: pickDate,
                                child: Container(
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
                                      width: selectedDate == null ? 1 : 2,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Appointment Date",
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Color(0xFF6B7280),
                                            ),
                                          ),
                                          SizedBox(height: 4),
                                          Text(
                                            selectedDate == null
                                                ? "Tap to select"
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
                              ),
                              SizedBox(height: 8),
                              Text(
                                "Select the date for your appointment",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF6B7280),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: 24),

                      // Time Selection Card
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
                                  Icon(Iconsax.clock, color: Color(0xFF0EA5E9), size: 24),
                                  SizedBox(width: 12),
                                  Text(
                                    "Select Time",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF1F2937),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              
                              // Time Picker Button
                              GestureDetector(
                                onTap: pickTime,
                                child: Container(
                                  padding: EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFF3F4F6),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: Colors.grey[300]!),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Custom Time",
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Color(0xFF6B7280),
                                            ),
                                          ),
                                          SizedBox(height: 4),
                                          Text(
                                            selectedTime == null
                                                ? "Pick a specific time"
                                                : selectedTime!.format(context),
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF1F2937),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Icon(Iconsax.clock_1, color: Color(0xFF0EA5E9)),
                                    ],
                                  ),
                                ),
                              ),
                              
                              SizedBox(height: 16),
                              Text(
                                "Or choose from available slots:",
                                style: TextStyle(
                                  color: Color(0xFF6B7280),
                                ),
                              ),
                              
                              SizedBox(height: 12),
                              
                              // Time Slots Grid
                              GridView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  childAspectRatio: 2.5,
                                ),
                                itemCount: timeSlots.length,
                                itemBuilder: (context, index) {
                                  final slot = timeSlots[index];
                                  final isSelected = selectedSlot == slot;
                                  
                                  return GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        selectedSlot = slot;
                                        selectedTime = null; // Clear custom time
                                      });
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? Color(0xFF0EA5E9)
                                            : Color(0xFFF3F4F6),
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: isSelected
                                              ? Color(0xFF0EA5E9)
                                              : Colors.grey[300]!,
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          slot,
                                          style: TextStyle(
                                            color: isSelected
                                                ? Colors.white
                                                : Color(0xFF1F2937),
                                            fontWeight: isSelected
                                                ? FontWeight.w600
                                                : FontWeight.normal,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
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
                                    "Appointment Guidelines",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF0369A1),
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _buildBulletPoint("Arrive 15 minutes before your appointment"),
                                      _buildBulletPoint("Bring your ID and medical records"),
                                      _buildBulletPoint("Consultation duration: 15-30 minutes"),
                                      _buildBulletPoint("Cancel at least 2 hours in advance if needed"),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 40),

                      // Confirm Booking Button
                      Container(
                        padding: EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Color(0xFF0EA5E9),
                              Color(0xFF3B82F6),
                            ],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0xFF0EA5E9).withOpacity(0.3),
                              blurRadius: 20,
                              offset: Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Iconsax.calendar_tick,
                              size: 40,
                              color: Colors.white,
                            ),
                            SizedBox(height: 16),
                            Text(
                              "CONFIRM APPOINTMENT",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 1,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Secure your consultation slot",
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
                                onPressed: isSubmitting ? null : bookAppointment,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: Color(0xFF0EA5E9),
                                  padding: EdgeInsets.symmetric(vertical: 18),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  elevation: 0,
                                ),
                                child: isSubmitting
                                    ? SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF0EA5E9)),
                                        ),
                                      )
                                    : Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(Iconsax.calendar_add, size: 22),
                                          SizedBox(width: 10),
                                          Text(
                                            "BOOK NOW",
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
                              "Your appointment will be confirmed instantly",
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
    );
  }

  Widget _buildDoctorInfo({required IconData icon, required String label, required String value}) {
    return Column(
      children: [
        Icon(icon, size: 20, color: Color(0xFF6B7280)),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Color(0xFF6B7280),
          ),
        ),
        SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1F2937),
          ),
        ),
      ],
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
      )
    );
  }
}