// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotspot/hotspot.dart';
import 'package:inovact/core/common_widgets/custom_bottom_nav_bar.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/features/connections/presentation/screens/connections_screen.dart';
import 'package:inovact/features/home/domain/entities/idea.dart';
import 'package:inovact/features/home/domain/entities/project.dart';
import 'package:inovact/features/home/domain/entities/thoughts.dart';
import 'package:inovact/features/home/presentation/screens/base_info_screen.dart';
import 'package:inovact/features/notifications/domain/entities/actor_entity.dart';
import 'package:inovact/features/notifications/domain/entities/notification_entity.dart';
import 'package:inovact/features/notifications/domain/repositories/notification_repository_interface.dart';
import 'package:inovact/features/profile/presentation/screens/profile.dart';
import 'package:inovact/features/teams/presentation/controllers/teams_cubit.dart';
import 'package:inovact/features/teams/presentation/screens/team_details_screen.dart';

part 'notification_event.dart';
part 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final NotificationRepository notificationRepository;
  NotificationBloc({required this.notificationRepository})
      : super(NotificationInitial()) {
    on<LoadNotifications>(_loadNotifications);
  }

  Future<void> _loadNotifications(
    NotificationEvent event,
    Emitter<NotificationState> emit,
  ) async {
    emit(NotificationLoading());
    try {
      List<NotificationEntity> data =
          await notificationRepository.getNotifications();
      if (data.isEmpty) {
        emit(NotificationEmpty());
      } else {
        emit(NotificationLoaded(data));
      }
    } catch (e) {
      emit(NotificationError(e.toString()));
    }
  }

  String getNotificationName(NotificationEntity data) {
    if (data.entityTypeId == 1) {
      return '${data.actor.firstName} liked your project';
    } else if (data.entityTypeId == 2) {
      return '${data.actor.firstName} commented on your project';
    } else if (data.entityTypeId == 6) {
      return '${data.actor.firstName} liked your idea';
    } else if (data.entityTypeId == 7) {
      return '${data.actor.firstName} commented on your idea';
    } else if (data.entityTypeId == 11) {
      return '${data.actor.firstName} liked your thought';
    } else if (data.entityTypeId == 12) {
      return '${data.actor.firstName} commented on your thought';
    } else if (data.entityTypeId == 16) {
      return '${data.actor.firstName} sent you a connection request';
    } else if (data.entityTypeId == 17) {
      return '${data.actor.firstName} accepted your connection request';
    } else if (data.entityTypeId == 21) {
      return 'Your request for joining the team is accepted';
    } else if (data.entityTypeId == 22) {
      return 'Document uploaded';
    } else if (data.entityTypeId == 23) {
      return 'You have a new joining request to your team';
    } else if (data.entityTypeId == 26) {
      return '${data.actor.firstName} sent you a message';
    } else if (data.entityTypeId == 31) {
      return 'Your friend ${data.actor.firstName} just signed up for Inovact Social using your referal link';
    } else {
      return 'Unread notfication';
    }
  }

  Future<dynamic> handleNotificationTapAction(
      NotificationEntity data, BuildContext context) async {
    if (data.entityTypeId == 1) {
      Project project = await getParticularProject(data.entityId);
      Navigator.of(context).push(MaterialPageRoute(
          builder: (ctx) => ProjectInfo(
                project: project,
              )));
    } else if (data.entityTypeId == 2) {
      Project project = await getParticularProject(data.entityId);
      Navigator.of(context).push(MaterialPageRoute(
          builder: (ctx) => ProjectInfo(
                project: project,
              )));
    } else if (data.entityTypeId == 6) {
      Ideas project = await getParticularIdea(data.entityId);
      Navigator.of(context).push(MaterialPageRoute(
          builder: (ctx) => ProjectInfo(
                project: project,
              )));
    } else if (data.entityTypeId == 7) {
      Ideas project = await getParticularIdea(data.entityId);
      Navigator.of(context).push(MaterialPageRoute(
          builder: (ctx) => ProjectInfo(
                project: project,
              )));
    } else if (data.entityTypeId == 11) {
      Thoughts project = await getParticularThought(data.entityId);
      Navigator.of(context).push(MaterialPageRoute(
          builder: (ctx) => ProjectInfo(
                project: project,
              )));
    } else if (data.entityTypeId == 12) {
      Thoughts project = await getParticularThought(data.entityId);
      Navigator.of(context).push(MaterialPageRoute(
          builder: (ctx) => ProjectInfo(
                project: project,
              )));
    } else if (data.entityTypeId == 16) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
            builder: (_) => ConnectionRequestsScreen(
                  initialIndex: 1,
                  isNotification: true,
                )),
      );
    } else if (data.entityTypeId == 17) {
      context
          .read<ProfileCubit>()
          .fetchUserProfile(id: data.actor.id.toString());
      Navigator.of(context).push(MaterialPageRoute(
          builder: (ctx) => ProfileScreen(
                isOtherProfile: true,
              )));
    } else if (data.entityTypeId == 21) {
     context.read<TeamsCubit>().fetchOneTeams(data.entityId);
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => TeamDetailsScreen(
                  initialIndex: 0,
                )),
      );
    } else if (data.entityTypeId == 22) {
      return 'Document uploaded';
    } else if (data.entityTypeId == 23) {
      context.read<TeamsCubit>().fetchOneTeams(data.actor.id);
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => TeamDetailsScreen(
                  initialIndex: 3,
                )),
      );
    } else if (data.entityTypeId == 26) {
      return '${data.actor.firstName} has sent you a message';
    } else if (data.entityTypeId == 31) {
      return 'Your friend ${data.actor.firstName} has just signed up for Inovact Social using your referal link';
    } else {
      return 'Unread notfication';
    }
  }

  String getNotificationIcon(NotificationEntity data) {
    if (data.entityTypeId == 1) {
      return 'assets/like.png';
    } else if (data.entityTypeId == 2) {
      return 'assets/comment.png';
    } else if (data.entityTypeId == 6) {
      return 'assets/like.png';
    } else if (data.entityTypeId == 7) {
      return 'assets/comment.png';
    } else if (data.entityTypeId == 11) {
      return 'assets/like.png';
    } else if (data.entityTypeId == 12) {
      return 'assets/comment.png';
    } else if (data.entityTypeId == 16) {
      return 'assets/connect.png';
    } else if (data.entityTypeId == 17) {
      return 'assets/connect.png';
    } else if (data.entityTypeId == 21) {
      return 'assets/project.png';
    } else if (data.entityTypeId == 22) {
      return 'assets/uploaded.png';
    } else if (data.entityTypeId == 23) {
      return 'assets/team.png';
    } else if (data.entityTypeId == 26) {
      return 'assets/message.png';
    } else if (data.entityTypeId == 31) {
      return 'assets/referral.png';
    } else {
      return 'assets/bell.png';
    }
  }

  Future<Project> getParticularProject(int id) async {
    return await notificationRepository.fetchParticularProject(id);
  }

  Future<Ideas> getParticularIdea(int id) async {
    return await notificationRepository.fetchParticularIdea(id);
  }

  Future<Thoughts> getParticularThought(int id) async {
    return await notificationRepository.fetchParticularThought(id);
  }
}
