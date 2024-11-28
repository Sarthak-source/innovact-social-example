import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:inovact/core/utils/snackbar.dart';



void httpErrorHandle(
    { required http.Response res,
      required BuildContext context,
      required VoidCallback onSuccess}) {
  switch (res.statusCode) {
    case 200:
      onSuccess();
      break;
    case 400:
      showSnackbar(jsonDecode(res.body)['errorMessage']??"errorMessage", context);
      break;
    case 404:
      showSnackbar(jsonDecode(res.body)['errorCode']??"ErrorCode", context);
      break;
    case 500:
      showSnackbar(jsonDecode(res.body)['errorMessage']??"error occurred", context);
      break;
    default:
      showSnackbar(jsonDecode(res.body.toString()), context);
  }
}
