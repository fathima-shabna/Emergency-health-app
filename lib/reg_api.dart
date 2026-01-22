import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

String baseurl ='';
Dio dio = Dio();

Future<String?> registerUser({
  required String name,
  required String dob,
  required String gender,
  // required String medicalhistory,
  required String email,
  required String password,
  required String address,
  required String contacno,
  required File? photo,
  required String bloodGroup,
  context
}) async {
  try {
    FormData formData = FormData.fromMap({
      'Name':name,
      'Dob':dob,
      'Gender':gender,
      // 'MedicalHistory':medicalhistory,
      'Email':email,
      'Address':address,
      'Username': email,
      'Password': password,
      'Contact_no':contacno,
      if(photo !=null)
      'Photo': await MultipartFile.fromFile(photo.path, filename: photo.path.split('/').last),
      'Blood_Group':bloodGroup
    });

    final response = await dio.post('$baseurl/User_Registration', data:formData);

    if(response.statusCode == 200 || response.statusCode == 201)
    {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Registration Successful!')));
      return "Registration Successful!";
    }
    else
    {
      return response.data['error'] ?? "Registration failed!";
    }
  }
  on DioException catch(e) {
    if (e.response !=null) {
      return e.response?.data['error']??"Error occured";
    }
    else{
      return "Network error: ${e.message}";
    }
  }
}