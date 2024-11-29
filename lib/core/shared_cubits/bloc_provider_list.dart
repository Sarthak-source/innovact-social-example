import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_bloc.dart';
import 'package:inovact/features/auth/presentation/controller/auth_bloc.dart';
import 'package:inovact/features/connections/presentation/controllers/connections_cubit.dart';
import 'package:inovact/features/home/presentation/controllers/home_cubit.dart';
import 'package:inovact/features/home/presentation/widgets/comments/widgets/tree_theme_data.dart';

class BlocProviderList {
  static List<BlocProvider> getProviders(BuildContext context) {
    return [
      BlocProvider<AuthBloc>(
        create: (_) => AuthBloc(FirebaseAuth.instance, GoogleSignIn()),
      ),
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
