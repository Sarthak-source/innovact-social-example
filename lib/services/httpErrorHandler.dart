import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

import '../utils/snackbar.dart';

final String baseUrl="https://api.inovact.in/v1";
void httpErrorHandle(
    { required http.Response res,
      required BuildContext context,
      required VoidCallback onSuccess}) {
  switch (res.statusCode) {
    case 200:
      onSuccess();
      break;
    case 400:
      showSnackbar(jsonDecode(res.body)['msg'], context);
      break;
    case 404:
      showSnackbar(jsonDecode(res.body)['msg'], context);
      break;
    case 500:
      showSnackbar(jsonDecode(res.body)['msg']??"error occurred", context);
      break;
    default:
      showSnackbar(jsonDecode(res.body.toString()), context);
  }
}
