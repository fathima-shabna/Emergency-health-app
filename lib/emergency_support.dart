// import 'package:flutter/material.dart';
// import 'package:vitasafe/emergency_reporting.dart';
// import 'package:vitasafe/fire_accident.dart';
// import 'package:vitasafe/medical_emergency.dart';
// import 'package:vitasafe/natural_disaster_support.dart';
// import 'package:vitasafe/public.dart';

// // Dummy page placeholders for navigation
// class ProfileManagementPage extends StatelessWidget {
//   const ProfileManagementPage({super.key});
//   @override
//   Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Profile Management')), body: const Center(child: Text('Profile Management Page')));
// }

// class TaskAssignmentPage extends StatelessWidget {
//   const TaskAssignmentPage({super.key});
//   @override
//   Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Task Assignment')), body: const Center(child: Text('Task Assignment Page')));
// }

// class NotificationsPage extends StatelessWidget {
//   const NotificationsPage({super.key});
//   @override
//   Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Notifications & Alerts')), body: const Center(child: Text('Notifications Page')));
// }

// class BloodDonationPage extends StatelessWidget {
//   const BloodDonationPage({super.key});
//   @override
//   Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Blood Donation Volunteering')), body: const Center(child: Text('Blood Donation Page')));
// }

// class FeedbackPage extends StatelessWidget {
//   const FeedbackPage({super.key});
//   @override
//   Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Feedback & Ratings')), body: const Center(child: Text('Feedback Page')));
// }

// class VolunteerEmergencySupportPage extends StatelessWidget {
//   const VolunteerEmergencySupportPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Emergency Support"),
//         backgroundColor: Colors.redAccent,
//       ),
//       drawer: Drawer(
//         child: ListView(
//           padding: EdgeInsets.zero,
//           children: [
//             const DrawerHeader(
//               decoration: BoxDecoration(color: Colors.redAccent),
//               child: Text('Volunteer Module', style: TextStyle(color: Colors.white, fontSize: 24)),
//             ),
//             ListTile(
//               leading: const Icon(Icons.person),
//               title: const Text('Profile Management'),
//               onTap: () {
//                 Navigator.pop(context);
//                 Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileManagementPage()));
//               },
//             ),
//             ListTile(
//               leading: const Icon(Icons.task),
//               title: const Text('Task Assignment'),
//               onTap: () {
//                 Navigator.pop(context);
//                 Navigator.push(context, MaterialPageRoute(builder: (_) => const TaskAssignmentPage()));
//               },
//             ),
//             ListTile(
//               leading: const Icon(Icons.notifications),
//               title: const Text('Notifications & Alerts'),
//               onTap: () {
//                 Navigator.pop(context);
//                 Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsPage()));
//               },
//             ),
//             ListTile(
//               leading: const Icon(Icons.bloodtype),
//               title: const Text('Blood Donation Volunteering'),
//               onTap: () {
//                 Navigator.pop(context);
//                 Navigator.push(context, MaterialPageRoute(builder: (_) => const BloodDonationPage()));
//               },
//             ),
//             ListTile(
//               leading: const Icon(Icons.feedback),
//               title: const Text('Feedback & Ratings'),
//               onTap: () {
//                 Navigator.pop(context);
//                 Navigator.push(context, MaterialPageRoute(builder: (_) => const FeedbackPage()));
//               },
//             ),
//           ],
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               "Emergency Support",
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 10),

//             const Text(
//               "Volunteers can respond quickly to emergencies, report incidents, and assist affected people.",
//               style: TextStyle(fontSize: 14, color: Colors.grey),
//             ),

//             const SizedBox(height: 20),

//             Expanded(
//               child: ListView(
//                 children: [
//                   buildEmergencyCard(
//                     context: context,
//                     route: AccidentAlertPage(),
//                     title: "Accident Alert",
//                     description: "Respond to road accidents and help victims immediately.",
//                     icon: Icons.warning_amber_rounded,
//                     color: Colors.redAccent,
//                   ),

//                   buildEmergencyCard(
//                     context: context,
//                     route: MedicalEmergencyPage(),
//                     title: "Medical Emergency",
//                     description: "Provide first aid and guide patients to nearest hospital.",
//                     icon: Icons.local_hospital,
//                     color: Colors.green,
//                   ),

//                   buildEmergencyCard(
//                     context: context,
//                     route: FireAccidentPage(),
//                     title: "Fire Accident",
//                     description: "Assist people during fire incidents and alert fire services.",
//                     icon: Icons.fire_truck,
//                     color: Colors.deepOrange,
//                   ),

//                   buildEmergencyCard(
//                     context: context,
//                     route: NaturalDisasterPage(),
//                     title: "Natural Disaster Support",
//                     description: "Help with rescue, relief distribution, and crowd management.",
//                     icon: Icons.flood,
//                     color: Colors.blueAccent,
//                   ),

//                   buildEmergencyCard(
//                     context: context,
//                     route: EmergencyReportingPage(),
//                     title: "Emergency Reporting",
//                     description: "Report emergencies with location details instantly.",
//                     icon: Icons.location_on,
//                     color: Colors.purple,
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget buildEmergencyCard({
//     required String title,
//     required String description,
//     required IconData icon,
//     required Color color,
//     required Widget route,
//     required BuildContext context
//   }) {
//     return InkWell(
//       onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => route,)),
//       child: Card(
        
//         elevation: 4,
//         margin: const EdgeInsets.symmetric(vertical: 10),
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Row(
//             children: [
//               CircleAvatar(
//                 radius: 26,
//                 backgroundColor: color,
//                 child: Icon(icon, color: Colors.white, size: 28),
//               ),
//               const SizedBox(width: 16),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
//                     ),
//                     const SizedBox(height: 6),
//                     Text(
//                       description,
//                       style: const TextStyle(fontSize: 14, color: Colors.black87),
//                     ),
//                   ],
//                 ),
//               ),
//               Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey.shade600),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:vitasafe/emergency_reporting.dart';
import 'package:vitasafe/fire_accident.dart';
import 'package:vitasafe/medical_emergency.dart';
import 'package:vitasafe/natural_disaster_support.dart';
import 'package:vitasafe/public.dart';
import 'package:iconsax/iconsax.dart';

// Dummy page placeholders for navigation
class ProfileManagementPage extends StatelessWidget {
  const ProfileManagementPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Profile Management')), body: const Center(child: Text('Profile Management Page')));
}

class TaskAssignmentPage extends StatelessWidget {
  const TaskAssignmentPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Task Assignment')), body: const Center(child: Text('Task Assignment Page')));
}

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Notifications & Alerts')), body: const Center(child: Text('Notifications Page')));
}

class BloodDonationPage extends StatelessWidget {
  const BloodDonationPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Blood Donation Volunteering')), body: const Center(child: Text('Blood Donation Page')));
}

class FeedbackPage extends StatelessWidget {
  const FeedbackPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Feedback & Ratings')), body: const Center(child: Text('Feedback Page')));
}

class VolunteerEmergencySupportPage extends StatelessWidget {
  const VolunteerEmergencySupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      drawer: _buildModernDrawer(context),
      body: CustomScrollView(
        slivers: [
          // Header with hero section
          SliverAppBar(
            expandedHeight: 220,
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
                    color: Color(0xFFFEE2E2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Iconsax.menu_1,
                    size: 22,
                    color: Color(0xFFDC2626),
                  ),
                ),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Color(0xFFF3F4F6),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: Icon(Iconsax.notification, size: 20, color: Color(0xFF6B7280)),
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsPage())),
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 60, bottom: 16),
              expandedTitleScale: 1,
              title: Container(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  "Emergency Support",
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
                      Color(0xFFFEE2E2),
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
                        child: Icon(
                          Iconsax.shield_tick,
                          size: 40,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 40),
                        child: Text(
                          "Volunteer Emergency Response",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF374151),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Welcome Card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFFFEE2E2),
                          Color(0xFFFECACA),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Color(0xFFFCA5A5)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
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
                            Iconsax.heart,
                            size: 30,
                            color: Color(0xFFDC2626),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Ready to Respond",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF991B1B),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                "Your help saves lives. Select an emergency type below to provide immediate assistance.",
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

                  // Emergency Response Grid
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Iconsax.warning_2, size: 24, color: Color(0xFFDC2626)),
                          const SizedBox(width: 12),
                          Text(
                            "Emergency Response Types",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Select the type of emergency you're responding to",
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Emergency Grid
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.85,
                    children: [
                      _buildEmergencyGridCard(
                        context: context,
                        route: AccidentAlertPage(),
                        title: "Accident Alert",
                        description: "Road accidents & collisions",
                        icon: Iconsax.car,
                        color: Color(0xFFDC2626),
                        gradient: [
                          Color(0xFFFEE2E2),
                          Color(0xFFFECACA),
                        ],
                      ),
                      _buildEmergencyGridCard(
                        context: context,
                        route: MedicalEmergencyPage(),
                        title: "Medical Emergency",
                        description: "First aid & medical help",
                        icon: Iconsax.health,
                        color: Color(0xFF10B981),
                        gradient: [
                          Color(0xFFD1FAE5),
                          Color(0xFFA7F3D0),
                        ],
                      ),
                      _buildEmergencyGridCard(
                        context: context,
                        route: FireAccidentPage(),
                        title: "Fire Accident",
                        description: "Fire rescue & evacuation",
                        icon: Iconsax.like,
                        color: Color(0xFFF59E0B),
                        gradient: [
                          Color(0xFFFEF3C7),
                          Color(0xFFFDE68A),
                        ],
                      ),
                      _buildEmergencyGridCard(
                        context: context,
                        route: NaturalDisasterPage(),
                        title: "Natural Disaster",
                        description: "Floods, earthquakes & storms",
                        icon: Iconsax.cloud_lightning,
                        color: Color(0xFF3B82F6),
                        gradient: [
                          Color(0xFFDBEAFE),
                          Color(0xFFBFDBFE),
                        ],
                      ),
                      _buildEmergencyGridCard(
                        context: context,
                        route: EmergencyReportingPage(),
                        title: "Emergency Report",
                        description: "Report new emergencies",
                        icon: Iconsax.document_text,
                        color: Color(0xFF8B5CF6),
                        gradient: [
                          Color(0xFFEDE9FE),
                          Color(0xFFDDD6FE),
                        ],
                      ),
                      _buildEmergencyGridCard(
                        context: context,
                        route: BloodDonationPage(),
                        title: "Blood Donation",
                        description: "Blood donation requests",
                        icon: Iconsax.blend,
                        color: Color(0xFFEC4899),
                        gradient: [
                          Color(0xFFFCE7F3),
                          Color(0xFFFBCFE8),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  // Quick Stats
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Color(0xFFF9FAFB),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Volunteer Quick Stats",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1F2937),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildStatItem(
                              value: "24/7",
                              label: "Availability",
                              icon: Iconsax.clock,
                              color: Color(0xFF3B82F6),
                            ),
                            _buildStatItem(
                              value: "5km",
                              label: "Response Radius",
                              icon: Iconsax.location,
                              color: Color(0xFF10B981),
                            ),
                            _buildStatItem(
                              value: "Immediate",
                              label: "Response Time",
                              icon: Iconsax.flash,
                              color: Color(0xFFF59E0B),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Active Alerts
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFF0EA5E9),
                          Color(0xFF3B82F6),
                        ],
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Iconsax.notification, size: 24, color: Colors.white),
                            const SizedBox(width: 12),
                            Text(
                              "Active Emergency Alerts",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "There are currently 3 active emergencies in your 5km radius that need volunteer assistance.",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              // Navigate to active alerts
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Color(0xFF0EA5E9),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Iconsax.eye, size: 20),
                                const SizedBox(width: 8),
                                Text(
                                  "VIEW ACTIVE ALERTS",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmergencyGridCard({
    required BuildContext context,
    required Widget route,
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required List<Color> gradient,
  }) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => route)),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.1),
              blurRadius: 15,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  size: 28,
                  color: color,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade700,
                ),
              ),
              const Spacer(),
              Row(
                children: [
                  Text(
                    "Respond Now",
                    style: TextStyle(
                      fontSize: 12,
                      color: color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Iconsax.arrow_right_3,
                    size: 16,
                    color: color,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem({
    required String value,
    required String label,
    required IconData icon,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: 24,
            color: color,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F2937),
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Color(0xFF6B7280),
          ),
        ),
      ],
    );
  }

  Drawer _buildModernDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      width: MediaQuery.of(context).size.width * 0.8,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Drawer Header
          Container(
            height: 180,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFEF4444),
                  Color(0xFFDC2626),
                ],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 70,
                    height: 70,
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
                      Iconsax.profile_circle,
                      size: 40,
                      color: Color(0xFFDC2626),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Volunteer Dashboard",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Emergency Response System",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Drawer Items
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildDrawerItem(
                  icon: Iconsax.profile_circle,
                  title: "Profile Management",
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileManagementPage())),
                ),
                const SizedBox(height: 8),
                _buildDrawerItem(
                  icon: Iconsax.task_square,
                  title: "Task Assignment",
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TaskAssignmentPage())),
                ),
                const SizedBox(height: 8),
                _buildDrawerItem(
                  icon: Iconsax.notification,
                  title: "Notifications & Alerts",
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsPage())),
                ),
                const SizedBox(height: 8),
                _buildDrawerItem(
                  icon: Iconsax.blend,
                  title: "Blood Donation",
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BloodDonationPage())),
                ),
                const SizedBox(height: 8),
                _buildDrawerItem(
                  icon: Iconsax.star,
                  title: "Feedback & Ratings",
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FeedbackPage())),
                ),
                const SizedBox(height: 8),
                _buildDrawerItem(
                  icon: Iconsax.setting_2,
                  title: "Settings",
                  onTap: () {},
                ),
                const SizedBox(height: 8),
                _buildDrawerItem(
                  icon: Iconsax.logout,
                  title: "Logout",
                  onTap: () {
                    Navigator.pop(context);
                    // Handle logout
                  },
                ),
              ],
            ),
          ),

          // Divider
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Divider(color: Colors.grey.shade300),
          ),

          // Emergency Contacts
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Emergency Contacts",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 12),
                _buildEmergencyContact("112", "Emergency"),
                _buildEmergencyContact("108", "Ambulance"),
                _buildEmergencyContact("101", "Fire"),
                _buildEmergencyContact("100", "Police"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Color(0xFFF3F4F6),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          size: 20,
          color: Color(0xFF6B7280),
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 15,
          color: Color(0xFF374151),
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Icon(
        Iconsax.arrow_right_3,
        size: 18,
        color: Color(0xFF9CA3AF),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 8),
      onTap: onTap,
    );
  }

  Widget _buildEmergencyContact(String number, String service) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: Color(0xFFFEF2F2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Iconsax.call,
              size: 16,
              color: Color(0xFFDC2626),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service,
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ),
          Text(
            number,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFFDC2626),
            ),
          ),
        ],
      ),
    );
  }
}
