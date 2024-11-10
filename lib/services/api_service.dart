
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:http/http.dart' as http;
import 'package:myapp/utils/snackbar.dart';

class ApiService {
  final FirebaseFunctions functions = FirebaseFunctions.instance;

  final String baseUrl="www.example.com";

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
