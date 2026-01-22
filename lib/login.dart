// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:vitasafe/fcm_service.dart';
// import 'package:vitasafe/login_api.dart';
// import 'package:vitasafe/main.dart';
// import 'package:vitasafe/public.dart';
// import 'package:vitasafe/register.dart';
// import 'package:vitasafe/volunteer_registration.dart';

// class LoginScreen extends StatefulWidget {
//    LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {

//   Future<void> requestPermission() async {
//   FirebaseMessaging messaging = FirebaseMessaging.instance;

//   await messaging.requestPermission(
//     alert: true,
//     badge: true,
//     sound: true,
//   );
// }

// void initFCMListeners() {
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       final alert = message.notification?.body ?? 'Emergency Alert';

//       notificationsPlugin.show(
//   DateTime.now().millisecondsSinceEpoch ~/ 1000,
//   '🚨 VitaSafe Alert',
//   alert,
//   const NotificationDetails(
//     android: AndroidNotificationDetails(
//       'alert_channel',
//       'Alerts',
//       importance: Importance.max,
//       priority: Priority.high,
//     ),
//   ),
// );

//     });
//   }

// //   void sendTokenToBackend(String volunteerId) async {
// //   String? token = await FCMService.getToken();

// //   if (token == null) {
// //     print("❌ FCM token null");
// //     return;
// //   }

// //   print("📱 FCM TOKEN: $token");

// //   await saveVolunteerFCMToken(
// //     volunteerId: volunteerId,
// //     fcmToken: token,
// //   );
// // }



//   TextEditingController username = TextEditingController();

//   TextEditingController password = TextEditingController();

//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     requestPermission();
//     initFCMListeners();       // start listening
    
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Login Screen'),
//         centerTitle: true,
//         backgroundColor: const Color.fromARGB(255, 175, 156, 148),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               TextFormField(
//                 controller: username,
//                 decoration: InputDecoration(
//                   labelText: 'Username',
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//               ),
//               SizedBox(height: 20,),
//               TextFormField(
//                 controller: password,
//                 decoration: InputDecoration(
//                   labelText: 'Password',
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12)
//                   )
//                 ),
//               ),
//               SizedBox(height: 20),
//               ElevatedButton(onPressed: (){
//                 loginuser(username: username.text, password: password.text,context: context);
//               }, child: Text('LOGIN')),
//               TextButton(onPressed: (){
//                 Navigator.push(context,MaterialPageRoute(builder: (context) => RegisterScreen(),));
//               }, child: Text('Do not have an account ! REGISTER')),
//               TextButton(onPressed: (){
//                 Navigator.push(context,MaterialPageRoute(builder: (context) => VolunteerRegistrationPage(),));
//               }, child: Text('Register as volunteer')),
//               TextButton(onPressed: (){
//                 Navigator.push(context,MaterialPageRoute(builder: (context) => AccidentAlertPage(),));
//               }, child: Text('Guest login'))
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:vitasafe/fcm_service.dart';
import 'package:vitasafe/login_api.dart';
import 'package:vitasafe/main.dart';
import 'package:vitasafe/public.dart';
import 'package:vitasafe/register.dart';
import 'package:vitasafe/volunteer_registration.dart';
import 'package:iconsax/iconsax.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  Future<void> requestPermission() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  void initFCMListeners() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final alert = message.notification?.body ?? 'Emergency Alert';

      notificationsPlugin.show(
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
        '🚨 VitaSafe Alert',
        alert,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'alert_channel',
            'Alerts',
            importance: Importance.max,
            priority: Priority.high,
          ),
        ),
      );
    });
  }

  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    requestPermission();
    initFCMListeners();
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
              Color(0xFF6A11CB).withOpacity(0.1),
              Color(0xFF2575FC).withOpacity(0.05),
            ],
          ),
        ),
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height,
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Logo and Welcome Section
                    Center(
                      child: Column(
                        children: [
                          Image.asset('assets/vitasafe.png', fit: BoxFit.contain),
                          // Container(
                          //   width: 80,
                          //   height: 80,
                          //   decoration: BoxDecoration(
                          //     gradient: LinearGradient(
                          //       colors: [
                          //         Color(0xFF6A11CB),
                          //         Color(0xFF2575FC),
                          //       ],
                          //       begin: Alignment.topLeft,
                          //       end: Alignment.bottomRight,
                          //     ),
                          //     borderRadius: BorderRadius.circular(20),
                          //     boxShadow: [
                          //       BoxShadow(
                          //         color: Color(0xFF6A11CB).withOpacity(0.3),
                          //         blurRadius: 15,
                          //         offset: Offset(0, 4),
                          //       ),
                          //     ],
                          //   ),
                          //   child:
                          //   Image.asset('assets/vitasafe.png', fit: BoxFit.contain),
                            
                          //   //  Icon(
                          //   //   Icons.medical_services_outlined,
                          //   //   size: 40,
                          //   //   color: Colors.white,
                          //   // ),
                          // ),
                          // SizedBox(height: 20),
                          Text(
                            'Welcome Back',
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2D3748),
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Sign in to continue to VitaSafe',
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFF718096),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 50),

                    // Login Form
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 30,
                            offset: Offset(0, 10),
                          ),
                        ],
                      ),
                      padding: EdgeInsets.all(24),
                      child: Column(
                        children: [
                          // Username Field
                          Container(
                            decoration: BoxDecoration(
                              color: Color(0xFFF7FAFC),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: TextFormField(
                              controller: username,
                              decoration: InputDecoration(
                                labelText: 'Username or Email',
                                labelStyle: TextStyle(color: Color(0xFF718096)),
                                border: InputBorder.none,
                                prefixIcon: Icon(
                                  Iconsax.user,
                                  color: Color(0xFF6A11CB),
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 18,
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: 16),

                          // Password Field
                          Container(
                            decoration: BoxDecoration(
                              color: Color(0xFFF7FAFC),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: TextFormField(
                              controller: password,
                              obscureText: _obscurePassword,
                              decoration: InputDecoration(
                                labelText: 'Password',
                                labelStyle: TextStyle(color: Color(0xFF718096)),
                                border: InputBorder.none,
                                prefixIcon: Icon(
                                  Iconsax.lock,
                                  color: Color(0xFF6A11CB),
                                ),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword
                                        ? Iconsax.eye
                                        : Iconsax.eye_slash,
                                    color: Color(0xFF718096),
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 18,
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: 8),

                          // Forgot Password
                          // Align(
                          //   alignment: Alignment.centerRight,
                          //   child: TextButton(
                          //     onPressed: () {
                          //       // Add forgot password functionality
                          //     },
                          //     child: Text(
                          //       'Forgot Password?',
                          //       style: TextStyle(
                          //         color: Color(0xFF6A11CB),
                          //         fontWeight: FontWeight.w500,
                          //       ),
                          //     ),
                          //   ),
                          // ),

                          SizedBox(height: 24),

                          // Login Button
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: _isLoading
                                  ? null
                                  : () {
                                      setState(() {
                                        _isLoading = true;
                                      });
                                      loginuser(
                                        username: username.text,
                                        password: password.text,
                                        context: context,
                                      ).then((_) {
                                        if (mounted) {
                                          setState(() {
                                            _isLoading = false;
                                          });
                                        }
                                      });
                                    },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF6A11CB),
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(vertical: 18),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 0,
                              ),
                              child: _isLoading
                                  ? SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                                Colors.white),
                                      ),
                                    )
                                  : Text(
                                      'SIGN IN',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                            ),
                          ),

                          SizedBox(height: 24),

                          // Divider with OR
                          Row(
                            children: [
                              Expanded(
                                child: Divider(
                                  color: Color(0xFFE2E8F0),
                                  thickness: 1,
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                child: Text(
                                  'OR',
                                  style: TextStyle(
                                    color: Color(0xFF718096),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Divider(
                                  color: Color(0xFFE2E8F0),
                                  thickness: 1,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 24),

                          // Alternative Actions
                          Column(
                            children: [
                              OutlinedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => RegisterScreen(),
                                    ),
                                  );
                                },
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Color(0xFF6A11CB),
                                  side: BorderSide(color: Color(0xFF6A11CB)),
                                  padding: EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Iconsax.user_add, size: 20),
                                    SizedBox(width: 8),
                                    Text(
                                      'Create New Account',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              SizedBox(height: 12),

                              OutlinedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          VolunteerRegistrationPage(),
                                    ),
                                  );
                                },
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Color(0xFF2575FC),
                                  side: BorderSide(color: Color(0xFF2575FC)),
                                  padding: EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Iconsax.heart, size: 20),
                                    SizedBox(width: 8),
                                    Text(
                                      'Become a Volunteer',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              SizedBox(height: 12),

                              OutlinedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => AccidentAlertPage(),
                                    ),
                                  );
                                },
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Color(0xFF34D399),
                                  side: BorderSide(color: Color(0xFF34D399)),
                                  padding: EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Iconsax.login, size: 20),
                                    SizedBox(width: 8),
                                    Text(
                                      'Continue as Guest',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 32),

                    // Footer
                    Center(
                      child: Column(
                        children: [
                          Text(
                            'By continuing, you agree to our',
                            style: TextStyle(
                              color: Color(0xFF718096),
                              fontSize: 14,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              TextButton(
                                onPressed: () {
                                  // Terms
                                },
                                child: Text(
                                  'Terms of Service',
                                  style: TextStyle(
                                    color: Color(0xFF6A11CB),
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              Text(
                                ' and ',
                                style: TextStyle(
                                  color: Color(0xFF718096),
                                  fontSize: 14,
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  // Privacy Policy
                                },
                                child: Text(
                                  'Privacy Policy',
                                  style: TextStyle(
                                    color: Color(0xFF6A11CB),
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}