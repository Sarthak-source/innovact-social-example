import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/features/connections/presentation/controllers/connections_cubit.dart';
import 'package:myapp/features/home/presentation/controllers/home_cubit.dart';

class BlocProviderList {
  static List<BlocProvider> getProviders(BuildContext context) {
    return [
      BlocProvider<HomeCubit>(
        create: (_) => HomeCubit(),
      ),
      BlocProvider<ConnectionsCubit>(
        create: (_) => ConnectionsCubit(),
      ),
    ];
  }
}
