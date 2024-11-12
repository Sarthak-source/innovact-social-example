import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Import Firebase Auth for token
import 'package:myapp/utils/snackbar.dart';

import 'httpErrorHandler.dart';

class ApiService {
  final FirebaseFunctions functions = FirebaseFunctions.instance;
  final String baseUrl = "http://api.inovact.in:3002/";
  Future<void> fetchAllProject({required BuildContext context}) async {
    try {
      final User? user = FirebaseAuth.instance.currentUser;
      final idToken = await user?.getIdToken(); // Fetch Firebase token
      print("method calling");
      final url = Uri.parse('${baseUrl}post');
      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $idToken', // Add token to Authorization header
          'Content-Type': 'application/json',
        },
      );

      if(context.mounted){
        httpErrorHandle(
          res: response,
          context: context,
          onSuccess: () {
            final data = jsonDecode(response.body);
            if (kDebugMode) {
              print("Projects fetched successfully: $data");
            }
          },
        );
      }
    } catch (error) {
      if (kDebugMode) {
        print("Error fetching projects: $error");
      }
    }
  }
  Future<List<dynamic>> fetchAllProjects() async {
    try {
      final HttpsCallable callable = functions.httpsCallable('fetchAllProjects');
      final result = await callable.call();
      return result.data; // Assuming the API returns a list of projects
    } catch (error) {
      print("Error fetching projects: $error");
      return [];
    }
  }


}
