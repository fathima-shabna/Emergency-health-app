// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:vitasafe/login_api.dart';
// import 'package:vitasafe/reg_api.dart';

// class VolunteerProfilePage extends StatefulWidget {
  

//   const VolunteerProfilePage({super.key});

//   @override
//   State<VolunteerProfilePage> createState() => _VolunteerProfilePageState();
// }

// class _VolunteerProfilePageState extends State<VolunteerProfilePage> {
//   bool isEditing = false;
//   bool isLoading = true;

//   final Dio dio = Dio();

//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController phoneController = TextEditingController();
//   final TextEditingController addressController = TextEditingController();
//   final TextEditingController skillsController = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     fetchProfile();
//   }

//   /// 🔹 GET PROFILE
//   Future<void> fetchProfile() async {
//     try {
//       final response = await dio.get(
//         "$baseurl/volunteer_profile/$lid",
//       );

//       final data = response.data;

//       nameController.text = data["Name"] ?? "";
//       emailController.text = data["Email"] ?? "";
//       phoneController.text = data["Phone"]?.toString() ?? "";
//       addressController.text = data["Address"] ?? "";
//       skillsController.text = data["Skills"] ?? "";

//       setState(() => isLoading = false);
//     } catch (e) {
//       debugPrint("Fetch error: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Failed to load profile")),
//       );
//     }
//   }

//   /// 🔹 UPDATE PROFILE
//   Future<void> updateProfile() async {
//     try {
//       await dio.put(
//         "$baseurl/volunteer_profile/$lid",
//         data: {
//           "Name": nameController.text,
//           "Email": emailController.text,
//           "Phone": phoneController.text,
//           "Address": addressController.text,
//           "Skills": skillsController.text,
//         },
//       );

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Profile Updated Successfully")),
//       );
//     } catch (e) {
//       debugPrint("Update error: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Update failed")),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Volunteer Profile"),
//         backgroundColor: Colors.teal,
//         actions: [
//           IconButton(
//             icon: Icon(isEditing ? Icons.check : Icons.edit),
//             onPressed: () async {
//               if (isEditing) {
//                 await updateProfile();
//               }
//               setState(() => isEditing = !isEditing);
//             },
//           )
//         ],
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : Padding(
//               padding: const EdgeInsets.all(16),
//               child: SingleChildScrollView(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       "Volunteer Profile Details",
//                       style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                     ),
//                     const SizedBox(height: 20),

//                     buildField("Full Name", nameController),
//                     buildEmailField("Email", emailController),
//                     buildField("Phone", phoneController),
//                     buildField("Address", addressController, maxLines: 2),
//                     buildField("Skills", skillsController),
//                   ],
//                 ),
//               ),
//             ),
//     );
//   }

//   Widget buildField(String label, TextEditingController controller,
//       {int maxLines = 1}) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label,
//             style: const TextStyle(
//                 fontSize: 14, fontWeight: FontWeight.w600)),
//         const SizedBox(height: 8),
//         TextField(
//           controller: controller,
//           enabled: isEditing,
//           maxLines: maxLines,
//           decoration: const InputDecoration(
//             border: OutlineInputBorder(),
//           ),
//         ),
//         const SizedBox(height: 16),
//       ],
//     );
//   }

//   Widget buildEmailField(String label, TextEditingController controller,
//       {int maxLines = 1}) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label,
//             style: const TextStyle(
//                 fontSize: 14, fontWeight: FontWeight.w600)),
//         const SizedBox(height: 8),
//         TextField(
//           readOnly: true,
//           controller: controller,
//           enabled: isEditing,
//           maxLines: maxLines,
//           decoration: const InputDecoration(
//             border: OutlineInputBorder(),
//           ),
//         ),
//         const SizedBox(height: 16),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:vitasafe/login_api.dart';
import 'package:vitasafe/reg_api.dart';

class VolunteerProfilePage extends StatefulWidget {
  const VolunteerProfilePage({super.key});

  @override
  State<VolunteerProfilePage> createState() => _VolunteerProfilePageState();
}

class _VolunteerProfilePageState extends State<VolunteerProfilePage> {
  bool isEditing = false;
  bool isLoading = true;
  bool _isUpdating = false;

  final Dio dio = Dio();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController skillsController = TextEditingController();
  final TextEditingController bioController = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    try {
      setState(() => isLoading = true);
      
      final response = await dio.get(
        "$baseurl/volunteer_profile/$lid",
      );

      final data = response.data;

      setState(() {
        nameController.text = data["Name"] ?? "";
        emailController.text = data["Email"] ?? "";
        phoneController.text = data["Phone"]?.toString() ?? "";
        addressController.text = data["Address"] ?? "";
        skillsController.text = data["Skills"] ?? "";
        bioController.text = data["Bio"] ?? "Experienced volunteer with a passion for community service.";
        isLoading = false;
      });
    } catch (e) {
      debugPrint("Fetch error: $e");
      setState(() => isLoading = false);
      _showErrorSnackBar('Failed to load profile');
    }
  }

  Future<void> updateProfile() async {
    if (!_validateForm()) return;

    setState(() => _isUpdating = true);

    try {
      await dio.put(
        "$baseurl/volunteer_profile/$lid",
        data: {
          "Name": nameController.text,
          "Email": emailController.text,
          "Phone": phoneController.text,
          "Address": addressController.text,
          "Skills": skillsController.text,
        },
      );

      _showSuccessSnackBar('Profile updated successfully');
      setState(() {
        isEditing = false;
        _isUpdating = false;
      });
    } catch (e) {
      debugPrint("Update error: $e");
      setState(() => _isUpdating = false);
      _showErrorSnackBar('Failed to update profile');
    }
  }

  bool _validateForm() {
    if (nameController.text.isEmpty) {
      _showErrorDialog('Please enter your name');
      return false;
    }
    if (phoneController.text.isEmpty) {
      _showErrorDialog('Please enter your phone number');
      return false;
    }
    if (skillsController.text.isEmpty) {
      _showErrorDialog('Please enter your skills');
      return false;
    }
    return true;
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.error_outline, color: Colors.red),
            SizedBox(width: 8),
            Text('Validation Error'),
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

  Widget _buildProfileHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.teal,
            Colors.teal.shade700,
          ],
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 10),
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 3),
            ),
            child: const Icon(
              Icons.person,
              size: 50,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            nameController.text.isNotEmpty ? nameController.text : 'Volunteer',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            emailController.text.isNotEmpty ? emailController.text : 'volunteer@example.com',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.volunteer_activism, size: 14, color: Colors.white),
                SizedBox(width: 6),
                Text(
                  'Active Volunteer',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileInfoItem({
    required IconData icon,
    required String label,
    required String value,
    bool isEditable = true,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 20, color: Colors.teal),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                isEditing && isEditable
                    ? TextField(
                        controller: label == 'Name' ? nameController :
                                 label == 'Phone' ? phoneController :
                                 label == 'Address' ? addressController :
                                 label == 'Skills' ? skillsController :
                                 bioController,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: Colors.grey[300]!),
                          ),
                          contentPadding: const EdgeInsets.all(12),
                        ),
                        maxLines: label == 'Address' || label == 'Bio' ? 2 : 1,
                      )
                    : Text(
                        value,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingSkeleton() {
    return Column(
      children: [
        // Header skeleton
        Container(
          height: 200,
          color: Colors.grey[200],
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ],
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
        title: Text(
          isEditing ? 'Edit Profile' : 'My Profile',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          if (!isEditing && !isLoading)
            IconButton(
              icon: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.edit, size: 20),
              ),
              onPressed: () {
                setState(() => isEditing = true);
              },
              tooltip: 'Edit Profile',
            ),
        ],
      ),
      body: isLoading
          ? _buildLoadingSkeleton()
          : SingleChildScrollView(
              child: Column(
                children: [
                  _buildProfileHeader(),
                  
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        // Bio Section
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(Icons.description, color: Colors.teal, size: 20),
                                  SizedBox(width: 8),
                                  Text(
                                    'About Me',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              isEditing
                                  ? TextField(
                                      controller: bioController,
                                      maxLines: 3,
                                      decoration: InputDecoration(
                                        hintText: 'Tell us about yourself and your volunteering experience...',
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(8),
                                          borderSide: BorderSide(color: Colors.grey[300]!),
                                        ),
                                        contentPadding: const EdgeInsets.all(12),
                                      ),
                                    )
                                  : Text(
                                      bioController.text,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey[700],
                                        height: 1.5,
                                      ),
                                    ),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 20),
                        
                        // Profile Details Card
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(Icons.person_outline, color: Colors.teal, size: 20),
                                  SizedBox(width: 8),
                                  Text(
                                    'Profile Information',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              
                              _buildProfileInfoItem(
                                icon: Icons.person,
                                label: 'Name',
                                value: nameController.text.isNotEmpty ? nameController.text : 'Not provided',
                              ),
                              
                              _buildProfileInfoItem(
                                icon: Icons.email,
                                label: 'Email',
                                value: emailController.text.isNotEmpty ? emailController.text : 'Not provided',
                                isEditable: false,
                              ),
                              
                              _buildProfileInfoItem(
                                icon: Icons.phone,
                                label: 'Phone',
                                value: phoneController.text.isNotEmpty ? phoneController.text : 'Not provided',
                              ),
                              
                              _buildProfileInfoItem(
                                icon: Icons.location_on,
                                label: 'Address',
                                value: addressController.text.isNotEmpty ? addressController.text : 'Not provided',
                              ),
                              
                              _buildProfileInfoItem(
                                icon: Icons.psychology,
                                label: 'Skills',
                                value: skillsController.text.isNotEmpty ? skillsController.text : 'Not provided',
                              ),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 30),
                        
                        // Action Buttons
                        if (isEditing) ...[
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () {
                                    setState(() => isEditing = false);
                                    // Reset to original values
                                    fetchProfile();
                                  },
                                  style: OutlinedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(vertical: 16),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    side: const BorderSide(color: Colors.grey),
                                  ),
                                  child: const Text(
                                    'Cancel',
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: _isUpdating ? null : updateProfile,
                                  icon: _isUpdating
                                      ? const SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor: AlwaysStoppedAnimation(Colors.white),
                                          ),
                                        )
                                      : const Icon(Icons.save, size: 20),
                                  label: Text(
                                    _isUpdating ? 'SAVING...' : 'SAVE CHANGES',
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.teal,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(vertical: 16),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    elevation: 3,
                                    shadowColor: Colors.teal.withOpacity(0.3),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          
                          const SizedBox(height: 16),
                        ],
                        
                        // Statistics (Read-only mode)
                        // if (!isEditing) ...[
                        //   Container(
                        //     padding: const EdgeInsets.all(20),
                        //     decoration: BoxDecoration(
                        //       color: Colors.teal.withOpacity(0.1),
                        //       borderRadius: BorderRadius.circular(16),
                        //       border: Border.all(color: Colors.teal.withOpacity(0.2)),
                        //     ),
                        //     child: Row(
                        //       mainAxisAlignment: MainAxisAlignment.spaceAround,
                        //       children: [
                        //         _buildStatItem('12', 'Tasks Completed', Icons.check_circle),
                        //         _buildStatItem('5', 'Hours This Week', Icons.access_time),
                        //         _buildStatItem('98%', 'Rating', Icons.star),
                        //       ],
                        //     ),
                        //   ),
                          
                        //   const SizedBox(height: 20),
                        // ],
                      ],
                    ),
                  ),
                  
                  // Information Footer
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border(
                        top: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: Colors.teal,
                          size: 18,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Your profile information helps us match you with suitable volunteering opportunities.',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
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
    );
  }

  Widget _buildStatItem(String value, String label, IconData icon) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(icon, color: Colors.teal, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.teal,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }
}