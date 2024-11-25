import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';




class TreeThemeData {
  // ignore: constant_identifier_names
  static const TAG = 'TreeThemeData';

  final Color lineColor;
  final double lineWidth;

  const TreeThemeData({this.lineColor = Colors.grey, this.lineWidth = 2});
}



class TreeThemeCubit extends Cubit<TreeThemeData> {
  TreeThemeCubit() : super(const TreeThemeData());

  void updateTheme(TreeThemeData theme) {
    emit(theme);
  }
}


