// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:vitasafe/volunteer_reg_api.dart';

// class VolunteerRegistrationPage extends StatefulWidget {
//   const VolunteerRegistrationPage({super.key});

//   @override
//   _VolunteerRegistrationPageState createState() => _VolunteerRegistrationPageState();
// }

// class _VolunteerRegistrationPageState extends State<VolunteerRegistrationPage> {
//   final _formKey = GlobalKey<FormState>();

//   TextEditingController Name = TextEditingController();

//   TextEditingController Email = TextEditingController();

//   TextEditingController password=TextEditingController();

//   TextEditingController Age = TextEditingController();

//   String? selectedGender;

//   final List<String> genderList = ['Male','Female'];

//   TextEditingController Phone = TextEditingController();

//   TextEditingController Address = TextEditingController();

//   TextEditingController Skills = TextEditingController();

//   File? _image;
//   final ImagePicker _picker =ImagePicker();
// Future<void> _pickImage() async {
//   final XFile? pickedFile = await _picker.pickImage(
//     source: ImageSource.gallery,
//   );
//   if (pickedFile !=null){
//     setState(() {
//       _image = File(pickedFile.path);
//     });
//   }
// }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Volunteer Registration"),
//         backgroundColor: Colors.teal,
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: Column(
            
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Text(
//                 "Register as Volunteer",
//                 style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 20),
//               InkWell(
//                        onTap: _pickImage,
//                        child: CircleAvatar(
//                         radius: 35,
//                         backgroundColor: Colors.grey.shade400,
//                         backgroundImage: _image !=null
//                         ? FileImage(_image!)
//                         : null,
//                         child: _image == null
//                         ? const Icon(
//                          Icons.camera_alt_outlined,
//                          size:30, 
//                         )
//                         :null,
//                        ),

                       
//                       ),
//                       SizedBox(height: 40,),
//               // Full Name
//               TextFormField(
//                 controller: Name,
//                 decoration: InputDecoration(
//                   labelText: "Full Name",
//                   border: OutlineInputBorder(),
//                 ),
//                 validator: (value) => value!.isEmpty ? "Enter your name" : null,
               
//               ),
//               SizedBox(height: 16),

//               // Email
//               TextFormField(
//                 controller: Email,
//                 decoration: InputDecoration(
//                   labelText: "Email",
//                   border: OutlineInputBorder(),
//                 ),
//                 validator: (value) => value!.isEmpty ? "Enter email" : null,
          
//               ),
//               SizedBox(height: 16),
              
//               //password
//               TextFormField(
//                 controller: password,
//                 decoration: InputDecoration(
//                   labelText: "password",
//                   border: OutlineInputBorder(),
//                 ),
//                 validator: (value) => value!.isEmpty ? "Enter password" :null,
//                 ),
//                 SizedBox(height: 16),

//               // Phone
//               TextFormField(
//                 controller: Phone,
//                 decoration: InputDecoration(
//                   labelText: "Phone",
//                   border: OutlineInputBorder(),
//                 ),
//                 validator: (value) => value!.isEmpty ? "Enter phone number" : null,
//               ),
//               SizedBox(height: 16),

//               // Address
//               TextFormField(
//                 controller: Address,
//                 decoration: InputDecoration(
//                   labelText: "Address",
//                   border: OutlineInputBorder(),
//                 ),
//                 maxLines: 2,
//                 validator: (value) => value!.isEmpty ? "Enter address" : null,
//               ),
//               SizedBox(height: 16),


//               // Age
//               TextFormField(
//                 controller: Age,
//                 decoration: InputDecoration(
//                   labelText: "Age",
//                   border: OutlineInputBorder(),
//                 ),
//                 validator: (value) => value!.isEmpty ? "Enter age" : null,
          
//               ),
//               SizedBox(height: 16),

//               DropdownButtonFormField<String>(
//               initialValue: selectedGender,
//               items: genderList.map((String gender){
//                 return DropdownMenuItem<String>(
//                   value: gender,
//                   child: Text(gender),
//                 );    
//               }).toList(),
//               onChanged:(String? newValue) {
//                 setState(() {
//                   selectedGender = newValue!;
//                 });
//               },
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Pleases select a gender';
//                 }
//                 return null;
//               },
//               decoration: InputDecoration(
//                 labelText: 'Gender',
//                 border: OutlineInputBorder(borderSide: BorderSide.none),
//                 fillColor: Color.fromARGB(188, 242, 235, 235),
//                 filled: true,
//               ),
//             ),

// SizedBox(height: 16),
//               // Skills
//               TextFormField(
//                 controller: Skills,
//                 decoration: InputDecoration(
//                   labelText: "Skills (Optional)",
//                   border: OutlineInputBorder(),
//                 ),
//               ),
//               SizedBox(height: 16),

//               // Availability
//               // TextFormField(
//               //   decoration: InputDecoration(
//               //     labelText: "Availability (Days/Hours)",
//               //     border: OutlineInputBorder(),
//               //   ),
//               //   validator: (value) => value!.isEmpty ? "Enter availability" : null,
//               //   onSaved: (val) => availability = val,
//               // ),
//               // SizedBox(height: 20),

//               // Submit Button
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
//                   onPressed: () {
//                     if (_formKey.currentState!.validate()) {


//                       registerVolunteer(name: Name.text, email: Email.text, phone: Phone.text, address: Address.text, skills: Skills.text, photo: _image, age: Age.text, gender: selectedGender!,password: password.text);
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(content: Text("Registration submitted!")),
//                       );
//                     }
//                   },
//                   child: Text("Submit", style: TextStyle(fontSize: 18)),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:vitasafe/volunteer_reg_api.dart';
import 'package:iconsax/iconsax.dart';

class VolunteerRegistrationPage extends StatefulWidget {
  const VolunteerRegistrationPage({super.key});

  @override
  _VolunteerRegistrationPageState createState() => _VolunteerRegistrationPageState();
}

class _VolunteerRegistrationPageState extends State<VolunteerRegistrationPage> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool _obscurePassword = true;

  TextEditingController Name = TextEditingController();
  TextEditingController Email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController Age = TextEditingController();
  String? selectedGender;
  final List<String> genderList = ['Male', 'Female'];
  TextEditingController Phone = TextEditingController();
  TextEditingController Address = TextEditingController();
  TextEditingController Skills = TextEditingController();
  File? _image;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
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
              Color(0xFF4F46E5).withOpacity(0.1),
              Color(0xFF7E69AB).withOpacity(0.05),
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with back button
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF4F46E5)),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        "Become a Volunteer",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                          letterSpacing: -0.5,
                        ),
                      ),
                    ),
                  ],
                ),
                
                SizedBox(height: 10),
                
                Text(
                  "Join our community of heroes making a difference",
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF6B7280),
                  ),
                ),
                
                SizedBox(height: 30),
                
                // Profile Picture Section
                Center(
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Color(0xFF4F46E5),
                                width: 3,
                              ),
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFF4F46E5).withOpacity(0.1),
                                  Color(0xFF7E69AB).withOpacity(0.1),
                                ],
                              ),
                            ),
                            child: _image != null
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(50),
                                    child: Image.file(_image!, fit: BoxFit.cover),
                                  )
                                : Icon(
                                    Iconsax.profile_circle,
                                    size: 50,
                                    color: Color(0xFF4F46E5).withOpacity(0.5),
                                  ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: GestureDetector(
                              onTap: _pickImage,
                              child: Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Color(0xFF4F46E5),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Color(0xFF4F46E5).withOpacity(0.3),
                                      blurRadius: 10,
                                      offset: Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  Iconsax.camera,
                                  size: 18,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Text(
                        _image == null ? 'Add Profile Photo' : 'Photo Added ✓',
                        style: TextStyle(
                          color: _image == null ? Color(0xFF6B7280) : Color(0xFF10B981),
                        ),
                      ),
                    ],
                  ),
                ),
                
                SizedBox(height: 30),
                
                // Registration Form
                Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(color: Colors.grey[100]!),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: EdgeInsets.all(24),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          // Name Field
                          _buildFormField(
                            controller: Name,
                            label: "Full Name",
                            prefixIcon: Iconsax.user,
                            validator: (value) => value!.isEmpty ? "Please enter your name" : null,
                          ),
                          
                          SizedBox(height: 16),
                          
                          // Email Field
                          _buildFormField(
                            controller: Email,
                            label: "Email Address",
                            prefixIcon: Iconsax.sms,
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) => value!.isEmpty ? "Please enter your email" : null,
                          ),
                          
                          SizedBox(height: 16),
                          
                          // Password Field
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Color(0xFFF9FAFB),
                            ),
                            child: TextFormField(
                              controller: password,
                              obscureText: _obscurePassword,
                              decoration: InputDecoration(
                                labelText: "Password",
                                labelStyle: TextStyle(color: Color(0xFF6B7280)),
                                prefixIcon: Icon(Iconsax.lock, color: Color(0xFF4F46E5)),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword ? Iconsax.eye : Iconsax.eye_slash,
                                    color: Color(0xFF6B7280),
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none,
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 16,
                                ),
                                filled: true,
                                fillColor: Colors.transparent,
                              ),
                              validator: (value) => value!.isEmpty ? "Please enter a password" : null,
                            ),
                          ),
                          
                          SizedBox(height: 16),
                          
                          // Phone Field
                          _buildFormField(
                            controller: Phone,
                            label: "Phone Number",
                            prefixIcon: Iconsax.call,
                            keyboardType: TextInputType.phone,
                            validator: (value) => value!.isEmpty ? "Please enter your phone number" : null,
                          ),
                          
                          SizedBox(height: 16),
                          
                          // Age Field
                          _buildFormField(
                            controller: Age,
                            label: "Age",
                            prefixIcon: Iconsax.calendar_1,
                            keyboardType: TextInputType.number,
                            validator: (value) => value!.isEmpty ? "Please enter your age" : null,
                          ),
                          
                          SizedBox(height: 16),
                          
                          // Address Field
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Color(0xFFF9FAFB),
                            ),
                            child: TextFormField(
                              controller: Address,
                              maxLines: 2,
                              decoration: InputDecoration(
                                labelText: "Address",
                                labelStyle: TextStyle(color: Color(0xFF6B7280)),
                                prefixIcon: Icon(Iconsax.location, color: Color(0xFF4F46E5)),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none,
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 16,
                                ),
                                filled: true,
                                fillColor: Colors.transparent,
                              ),
                              validator: (value) => value!.isEmpty ? "Please enter your address" : null,
                            ),
                          ),
                          
                          SizedBox(height: 16),
                          
                          // Gender Dropdown
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Color(0xFFF9FAFB),
                            ),
                            child: DropdownButtonFormField<String>(
                              value: selectedGender,
                              items: genderList.map((String gender) {
                                return DropdownMenuItem<String>(
                                  value: gender,
                                  child: Row(
                                    children: [
                                      Icon(
                                        gender == 'Male' ? Iconsax.man : Iconsax.woman,
                                        color: Color(0xFF4F46E5),
                                        size: 20,
                                      ),
                                      SizedBox(width: 12),
                                      Text(
                                        gender,
                                        style: TextStyle(
                                          color: Color(0xFF374151),
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                );    
                              }).toList(),
                              onChanged: (String? newValue) {
                                setState(() {
                                  selectedGender = newValue!;
                                });
                              },
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please select your gender';
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                labelText: "Gender",
                                labelStyle: TextStyle(color: Color(0xFF6B7280)),
                                prefixIcon: Icon(Iconsax.profile_2user, color: Color(0xFF4F46E5)),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none,
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                                filled: true,
                                fillColor: Colors.transparent,
                              ),
                              dropdownColor: Colors.white,
                              icon: Icon(Iconsax.arrow_down_1, color: Color(0xFF6B7280)),
                              style: TextStyle(fontSize: 16, color: Color(0xFF374151)),
                            ),
                          ),
                          
                          SizedBox(height: 16),
                          
                          // Skills Field
                          _buildFormField(
                            controller: Skills,
                            label: "Skills (Optional)",
                            prefixIcon: Iconsax.bill,
                            hintText: "First aid, CPR, Medical training, etc.",
                          ),
                          
                          SizedBox(height: 8),
                          
                          // Skills hint
                          Padding(
                            padding: const EdgeInsets.only(left: 4),
                            child: Text(
                              "Mention any relevant skills or training",
                              style: TextStyle(
                                color: Color(0xFF9CA3AF),
                                fontSize: 12,
                              ),
                            ),
                          ),
                          
                          SizedBox(height: 30),
                          
                          // Benefits Section
                          Container(
                            padding: EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Color(0xFFF0F9FF),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Color(0xFFE0F2FE)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(Iconsax.star, color: Color(0xFF4F46E5), size: 18),
                                    SizedBox(width: 8),
                                    Text(
                                      "Volunteer Benefits:",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF1F2937),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 8),
                                _buildBenefit("Real-time emergency alerts"),
                                _buildBenefit("Community recognition"),
                                _buildBenefit("Training opportunities"),
                                _buildBenefit("Save lives in your community"),
                              ],
                            ),
                          ),
                          
                          SizedBox(height: 30),
                          
                          // Submit Button
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: _isLoading
                                  ? null
                                  : () {
                                      if (_formKey.currentState!.validate()) {
                                        setState(() {
                                          _isLoading = true;
                                        });
                                        
                                        registerVolunteer(
                                          name: Name.text,
                                          email: Email.text,
                                          phone: Phone.text,
                                          address: Address.text,
                                          skills: Skills.text,
                                          photo: _image,
                                          age: Age.text,
                                          gender: selectedGender!,
                                          password: password.text,
                                          context: context
                                        ).then((_) {
                                          if (mounted) {
                                            setState(() {
                                              _isLoading = false;
                                            });
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(
                                                content: Text("Registration submitted successfully!"),
                                                backgroundColor: Color(0xFF10B981),
                                                behavior: SnackBarBehavior.floating,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                              ),
                                            );
                                          }
                                        });
                                      }
                                    },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF4F46E5),
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(vertical: 18),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 0,
                                shadowColor: Color(0xFF4F46E5).withOpacity(0.3),
                              ),
                              child: _isLoading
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
                                        Icon(Iconsax.heart_add, size: 22),
                                        SizedBox(width: 10),
                                        Text(
                                          "BECOME A VOLUNTEER",
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                            ),
                          ),
                          
                          SizedBox(height: 20),
                          
                          // Terms and Privacy
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "By registering, you agree to our ",
                                style: TextStyle(
                                  color: Color(0xFF6B7280),
                                  fontSize: 14,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  // Show terms dialog
                                },
                                child: Text(
                                  "Terms & Privacy",
                                  style: TextStyle(
                                    color: Color(0xFF4F46E5),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required IconData prefixIcon,
    String? Function(String?)? validator,
    TextInputType keyboardType = TextInputType.text,
    String? hintText,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Color(0xFFF9FAFB),
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Color(0xFF6B7280)),
          hintText: hintText,
          hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
          prefixIcon: Icon(prefixIcon, color: Color(0xFF4F46E5)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          filled: true,
          fillColor: Colors.transparent,
        ),
        validator: validator,
      ),
    );
  }

  Widget _buildBenefit(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(Icons.check_circle, size: 16, color: Color(0xFF10B981)),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: Color(0xFF4B5563),
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}