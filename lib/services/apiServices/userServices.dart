import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

import '../httpErrorHandler.dart';

final String baseUrl = "http://api.inovact.in:3000/v1";

class UserServices {
  static Future<http.Response> updateUser(Map<String, dynamic> userData) async {
    final url = Uri.parse('$baseUrl/user'); // Replace endpoint as needed
    String? firebaseToken =
        await FirebaseAuth.instance.currentUser?.getIdToken();
    print(firebaseToken);
    final response = await http.put(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "$firebaseToken", // Add token if needed
      },
      body: jsonEncode(userData),
    );
    return response;
  }

  static Future<http.Response> fetchCurrentUser() async {
    final url = Uri.parse('$baseUrl/user'); // Adjust endpoint as needed
    String? firebaseToken =
        await FirebaseAuth.instance.currentUser?.getIdToken();
    final response = await http.get(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization":
            "$firebaseToken", // Include the token in the Authorization header
      },
    );
    return response;
  }

  static Future<http.Response> fetchConnections() async {
    final url = Uri.parse('$baseUrl/connections'); // Adjust endpoint as needed
    String? firebaseToken =
        await FirebaseAuth.instance.currentUser?.getIdToken();
    final response = await http.get(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization":
            "$firebaseToken", // Include the token in the Authorization header
      },
    );

    return response;
  }
}
