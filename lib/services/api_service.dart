
import 'package:cloud_functions/cloud_functions.dart';

class ApiService {
  final FirebaseFunctions functions = FirebaseFunctions.instance;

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
