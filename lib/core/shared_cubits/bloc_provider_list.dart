import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_bloc.dart';
import 'package:inovact/features/connections/presentation/controllers/connections_cubit.dart';
import 'package:inovact/features/home/presentation/controllers/home_cubit.dart';
import 'package:inovact/features/home/presentation/widgets/comments/widgets/tree_theme_data.dart';

class BlocProviderList {
  static List<BlocProvider> getProviders(BuildContext context) {
    return [
      BlocProvider<HomeCubit>(
        create: (_) => HomeCubit(),
      ),
      BlocProvider<ConnectionsCubit>(
        create: (_) => ConnectionsCubit(),
      ),
      BlocProvider<PostBloc>(
        create: (_) => PostBloc(),
      ),
      BlocProvider<TreeThemeCubit>(
        create: (_) => TreeThemeCubit(),
      ),
    ];
  }
}
