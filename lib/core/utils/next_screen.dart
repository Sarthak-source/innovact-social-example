

// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:inovact/core/services/http_api_service.dart';
// import 'package:inovact/core/services/http_error_handler.dart';
// import 'package:inovact/core/utils/snackbar.dart';



// Future<void> nextScreen({
//   required BuildContext context,
//   required Map<String, dynamic> newData,
//   required Widget nextScreen, // Widget to navigate to
//   required String message, // Success message to display
//   allowSnackbar=false
// }) async {
//   //http.Response response = await ApiService.updateRequest("/user",newData,);
//   if (context.mounted) {
//     httpErrorHandle(
//       res: response,
//       context: context,
//       onSuccess: () {
//         if(allowSnackbar) {
//           showSnackbar(message, context); // Display the custom message
//         }
//         if(message=="profile completed successfully"){
//           Future.delayed(Duration(milliseconds: 1000),() {
//             Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) {
//               return nextScreen; // Navigate to the specified screen
//             }),(route) => true,);
//           },);
//         }else{
//           Future.delayed(Duration(milliseconds: 1000),() {
//             Navigator.push(context, MaterialPageRoute(builder: (context) {
//               return nextScreen; // Navigate to the specified screen
//             }));
//           },);
//         }

//       },
//     );
//   }
// }
