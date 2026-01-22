// import 'package:flutter/material.dart';
// import 'package:vitasafe/BedBook.dart';
// import 'package:vitasafe/bedbookinghistory.dart';
// import 'package:vitasafe/bloodrequest.dart';
// import 'package:vitasafe/complaint.dart';
// import 'package:vitasafe/doctorbookinghistory.dart';
// import 'package:vitasafe/hospitalview.dart';
// import 'package:vitasafe/login.dart';
// import 'package:vitasafe/prediction.dart';
// import 'package:vitasafe/userviewvolunteers.dart';
// import 'package:vitasafe/vehiclebookinghistory.dart';
// import 'package:vitasafe/viewhospitalbed.dart';
// import 'package:vitasafe/viewhospitalsambulance.dart';

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});



//   void _onTapFeature(BuildContext context, String feature) {
//   Widget? targetPage;

//   switch (feature) {
//     case 'Book Vehicle':
//       targetPage = const NearbyhospitalAmbulance();
//       break;

//     case 'Book Doctor':
//       targetPage = const HospitalView();
//       break;

//     case 'Book Bed':
//       targetPage = const NearbyhospitalBed();
//       break;

//     case 'View doctor booking history':
//       targetPage = const DoctorBookingHistoryPage();
//       break;

//     case 'View vehicle booking history':
//       targetPage = const VehicleBookingHistoryPage();
//       break;

//     case 'View bed booking history':
//       targetPage = const BedBookingHistoryPage();
//       break;

//     case 'Complaints':
//       targetPage = ComplaintPage();
//       break;

//     case 'Notifications':
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Opening Notifications...')),
//       );
//       return;

//     case 'Nearby Volunteers':
//     targetPage = const NearbyVolunteersPage();
//     break;

//     case 'Blood request':
//     targetPage =  BloodRequestForm();
//     break;
//     case 'Predict Disease':
//       targetPage =  FirstAidChatBotPage();
//       break;

//     default:
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Tapped: $feature')),
//       );
//       return;
//   }

//  Navigator.push(context, MaterialPageRoute(builder: (_) => targetPage!));
// }


//   Widget _buildFeatureCard(
//     BuildContext context,
//     IconData icon,
//     String title,
//     Color color,
//   ) {
//     return GestureDetector(
//       onTap: () => _onTapFeature(context, title),
//       child: Card(
//         elevation: 4,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         color: color.withOpacity(0.1),
//         child: Container(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(icon, color: color, size: 40),
//               const SizedBox(height: 12),
//               Text(
//                 title,
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w600,
//                   color: color,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildRecentBooking(String title, String subtitle, IconData icon) {
//     return Card(
//       elevation: 1,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//       child: ListTile(
//         leading: Icon(icon, color: Colors.teal),
//         title: Text(title),
//         subtitle: Text(subtitle),
//         trailing: const Icon(Icons.arrow_forward_ios, size: 16),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('EasyBook Dashboard'),
//         centerTitle: true,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.notifications),
//             onPressed: () => _onTapFeature(context, 'Notifications'),
//           ),
//           IconButton(
//             icon: const Icon(Icons.logout),
//             onPressed: () => Navigator.pushAndRemoveUntil(
//               context,
//               MaterialPageRoute(builder: (context) => LoginScreen()),
//               (route) => false,
//             ),
//           ),
//         ],
//       ),
  
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'Hello, User 👋',
//               style: Theme.of(context).textTheme.headlineSmall,
//             ),
//             const SizedBox(height: 8),
//             Text(
//               'What would you like to do today?',
//               style: Theme.of(context).textTheme.bodyMedium,
//             ),
//             const SizedBox(height: 24),

//             // --- Feature Cards ---
//             GridView.count(
//               shrinkWrap: true,
//               physics: const NeverScrollableScrollPhysics(),
//               crossAxisCount: 2,
//               crossAxisSpacing: 14,
//               mainAxisSpacing: 16,
//               children: [
//                 _buildFeatureCard(
//                   context,
//                   Icons.directions_car,
//                   'Book Vehicle',
//                   Colors.teal,
//                 ),
//                 _buildFeatureCard(
//                   context,
//                   Icons.local_hospital,
//                   'Book Doctor',
//                   Colors.indigo,
//                 ),
//                 _buildFeatureCard(
//                   context,
//                   Icons.history,
//                   'Book Bed',
//                   Colors.orange,
//                 ),

//                 _buildFeatureCard(
//                   context,
//                   Icons.history,
//                   'View doctor booking history',
//                   Colors.yellow,
//                 ),
//                 _buildFeatureCard(
//                   context,
//                   Icons.history,
//                   'View vehicle booking history',
//                   Colors.orange,
//                 ),
//                 _buildFeatureCard(
//                   context,
//                   Icons.history,
//                   'View bed booking history',
//                   Colors.orange,
//                 ),
//                 _buildFeatureCard(
//                   context,
//                   Icons.history,
//                   'Complaints',
//                   Colors.orange,
//                 ),
//                 // _buildFeatureCard(
//                 //   context,
//                 //   Icons.warning,
//                 //   'View Alert',
//                 //   Colors.black,
//                 // ),
//                 _buildFeatureCard(context, Icons.bloodtype, 'Blood request', Colors.red),
//                 _buildFeatureCard(
//                   context,
//                   Icons.chat,
//                   'Predict Disease',
//                   Colors.blue,
//                 ),
//                 _buildFeatureCard(
//                   context,
//                   Icons.volunteer_activism,
//                   'Nearby Volunteers',
//                   Colors.green,
//                 ),

//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:vitasafe/BedBook.dart';
import 'package:vitasafe/bedbookinghistory.dart';
import 'package:vitasafe/bloodrequest.dart';
import 'package:vitasafe/complaint.dart';
import 'package:vitasafe/doctorbookinghistory.dart';
import 'package:vitasafe/hospitalview.dart';
import 'package:vitasafe/login.dart';
import 'package:vitasafe/prediction.dart';
import 'package:vitasafe/userviewvolunteers.dart';
import 'package:vitasafe/vehiclebookinghistory.dart';
import 'package:vitasafe/viewhospitalbed.dart';
import 'package:vitasafe/viewhospitalsambulance.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _onTapFeature(BuildContext context, String feature) {
    Widget? targetPage;

    switch (feature) {
      case 'Book Vehicle':
        targetPage = const NearbyhospitalAmbulance();
        break;
      case 'Book Doctor':
        targetPage = const HospitalView();
        break;
      case 'Book Bed':
        targetPage = const NearbyhospitalBed();
        break;
      case 'Doctor History':
        targetPage = const DoctorBookingHistoryPage();
        break;
      case 'Vehicle History':
        targetPage = const VehicleBookingHistoryPage();
        break;
      case 'Bed History':
        targetPage = const BedBookingHistoryPage();
        break;
      case 'Complaints':
        targetPage = ComplaintPage();
        break;
      case 'Notifications':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Opening Notifications...')),
        );
        return;
      case 'Volunteers':
        targetPage = const NearbyVolunteersPage();
        break;
      case 'Blood Request':
        targetPage = BloodRequestForm();
        break;
      case 'Predict Disease':
        targetPage = FirstAidChatBotPage();
        break;
      default:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Tapped: $feature')),
        );
        return;
    }

    Navigator.push(context, MaterialPageRoute(builder: (_) => targetPage!));
  }

  Widget _buildFeatureCard(
    BuildContext context,
    IconData icon,
    String title,
    Color color,
    Color bgColor,
  ) {
    return GestureDetector(
      onTap: () => _onTapFeature(context, title),
      child: Container(
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.grey[800],
              ),
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, color: Colors.teal, size: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'EasyBook',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1,
        shadowColor: Colors.teal.withOpacity(0.2),
        actions: [
          // IconButton(
          //   icon: const Icon(Icons.notifications_outlined),
          //   onPressed: () => _onTapFeature(context, 'Notifications'),
          //   color: Colors.teal,
          // ),
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () => Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => LoginScreen()),
              (route) => false,
            ),
            color: Colors.teal,
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Section
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.teal,
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.teal.shade600,
                      Colors.teal.shade400,
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Welcome back,',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white.withOpacity(0.9),
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'User! 👋',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Manage your healthcare needs efficiently',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white.withOpacity(0.8),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.health_and_safety,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Quick Actions Section
              _buildSectionTitle(Icons.flash_on, 'Quick Actions'),
              const SizedBox(height: 16),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.9,
                children: [
                  _buildFeatureCard(
                    context,
                    Icons.local_hospital,
                    'Book Doctor',
                    Colors.blue,
                    Colors.white,
                  ),
                  _buildFeatureCard(
                    context,
                    Icons.directions_car,
                    'Book Vehicle',
                    Colors.teal,
                    Colors.white,
                  ),
                  _buildFeatureCard(
                    context,
                    Icons.bed,
                    'Book Bed',
                    Colors.orange,
                    Colors.white,
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Emergency & Support Section
              _buildSectionTitle(Icons.emergency, 'Emergency & Support'),
              const SizedBox(height: 16),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.5,
                children: [
                  _buildFeatureCard(
                    context,
                    Icons.bloodtype,
                    'Blood Request',
                    Colors.red,
                    Colors.white,
                  ),
                  _buildFeatureCard(
                    context,
                    Icons.volunteer_activism,
                    'Volunteers',
                    Colors.green,
                    Colors.white,
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // History Section
              _buildSectionTitle(Icons.history, 'Booking History'),
              const SizedBox(height: 16),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.9,
                children: [
                  _buildFeatureCard(
                    context,
                    Icons.medical_services,
                    'Doctor History',
                    Colors.purple,
                    Colors.white,
                  ),
                  _buildFeatureCard(
                    context,
                    Icons.directions_car,
                    'Vehicle History',
                    Colors.indigo,
                    Colors.white,
                  ),
                  _buildFeatureCard(
                    context,
                    Icons.bed,
                    'Bed History',
                    Colors.amber,
                    Colors.white,
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Other Services Section
              Row(
                children: [
                  Expanded(
                    child: _buildFeatureCard(
                      context,
                      Icons.support_agent,
                      'Complaints',
                      Colors.deepOrange,
                      Colors.white,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildFeatureCard(
                      context,
                      Icons.medical_information,
                      'Predict Disease',
                      Colors.blueGrey,
                      Colors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Bottom Info Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.teal.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.teal.withOpacity(0.2)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info_outline, color: Colors.teal.shade600),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Need help? Tap on any service to get started',
                        style: TextStyle(
                          color: Colors.teal.shade800,
                          fontSize: 14,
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
}