// import 'package:dio/dio.dart';
// import 'package:inovact/core/constants/api_constants.dart';
// import 'package:inovact/core/network/network_dio.dart';

// abstract class SignUpRemoteDataSource {
//   Future<Response> signUpWithEmailPassword(Map<String, dynamic> userData);
// }

// class SignUpRemoteDataSourceImpl implements SignUpRemoteDataSource {
//   final DioClient dioClient;

//   SignUpRemoteDataSourceImpl(this.dioClient);

//   @override
//   Future<Response> signUpWithEmailPassword(Map<String, dynamic> userData) async {
//     try {
//       return await dioClient.post(
//         ApiEndpoints.user,
//         data: userData,
//       );
//     } catch (e) {
//       rethrow;
//     }
//   }
// }
