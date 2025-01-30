import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:inovact/core/constants/api_constants.dart';
import 'package:inovact/core/constants/couldinary_service.dart';
import 'package:inovact/core/network/network_dio.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/features/add_post/data/data_sources/add_post_api_service.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_bloc.dart';
import 'package:inovact/features/auth/presentation/controller/auth_bloc.dart';
import 'package:inovact/features/connections/data/data_sources/connections_api_service.dart';
import 'package:inovact/features/connections/presentation/controllers/connections_cubit.dart';
import 'package:inovact/features/home/data/data_sources/home_remote_datasource.dart';
import 'package:inovact/features/home/presentation/controllers/home_cubit.dart';
import 'package:inovact/features/home/presentation/widgets/comments/widgets/tree_theme_data.dart';
import 'package:inovact/features/messages/data/data_sources/messages_api_service.dart';
import 'package:inovact/features/messages/presentation/controllers/message_cubit.dart';
import 'package:inovact/features/notifications/data/data_sources/notification_remote_detasource.dart';
import 'package:inovact/features/notifications/data/repositories/notification_repository_impl.dart';
import 'package:inovact/features/notifications/presentation/controller/notification_bloc.dart';
import 'package:inovact/features/on_boarding/data/datasources/onboarding_remote_datasource.dart';
import 'package:inovact/features/on_boarding/presentation/controller/onboarding_cubit.dart';
import 'package:inovact/features/profile/data/data_sources/profile_api_service.dart';
import 'package:inovact/features/profile/presentation/controllers/profile_screen_cubit.dart';
import 'package:inovact/features/sign_up/data/datasources/sign_up_remote_datasource.dart';
import 'package:inovact/features/sign_up/presentation/bloc/sign_up_cubit.dart';
import 'package:inovact/features/teams/data/data_sources/teams_api_service.dart';
import 'package:inovact/features/teams/presentation/controllers/teams_cubit.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

class BlocProviderList {
  static List<BlocProvider> getProviders(BuildContext context) {
    DioClient dioClient = DioClient(ApiEndpoints.baseUrl);
    final io.Socket socket = io.io('http://api.inovact.in:3002/',
        io.OptionBuilder().setTransports(['websocket']).build());

    GoogleSignIn googleSignIn = GoogleSignIn();
    CloudinaryService cloudinaryService = CloudinaryService();

    return [
      BlocProvider<AuthBloc>(
        create: (_) => AuthBloc(FirebaseAuth.instance, googleSignIn),
      ),
      BlocProvider<ProfileScreenCubit>(
        create: (_) => ProfileScreenCubit(
          profileRemoteDataSource: ProfileRemoteDataSource(dioClient),
          cloudinaryService: cloudinaryService,
          profileCubit: ProfileCubit(dioClient),
        ),
      ),
      BlocProvider<ProfileCubit>(
        create: (_) => ProfileCubit(dioClient),
        //..initializeProfile(),
      ),
      BlocProvider<CreateAccountCubit>(
        create: (_) => CreateAccountCubit(
          signUpRemoteDataSource:
              SignUpRemoteDataSourceImpl(dioClient, FirebaseAuth.instance),
        ),
      ),
      BlocProvider<UserProfileCubit>(
        create: (_) => UserProfileCubit(
            userProfileRemoteDataSource:
                UserProfileRemoteDataSourceImpl(dioClient)),
      ),
      BlocProvider<HomeCubit>(
        create: (_) =>
            HomeCubit(homeRemoteDataSource: HomeRemoteDataSource(dioClient)),
      ),
      BlocProvider<ConnectionsCubit>(
        create: (_) => ConnectionsCubit(
            connectionsRemoteDataSource:
                ConnectionsRemoteDataSource(dioClient)),
      ),
      BlocProvider<PostBloc>(
        create: (_) =>
            PostBloc(AddPostApiService(dioClient), cloudinaryService),
      ),
      BlocProvider<TreeThemeCubit>(
        create: (_) => TreeThemeCubit(),
      ),
      BlocProvider<TeamsCubit>(
        create: (_) => TeamsCubit(
          TeamsRemoteDataSource(dioClient),
        ),
      ),
      BlocProvider<MessageCubit>(
        create: (_) => MessageCubit(
          MessagesSocketRepository(dioClient, socket),
        ),
      ),
      BlocProvider<NotificationBloc>(
        create: (_) => NotificationBloc(
            notificationRepository: NotificationRepositoryImpl(
                NotificationRemoteDatasource(dioClient))),
      ),
    ];
  }
}
