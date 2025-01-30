import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/features/notifications/domain/entities/actor_entity.dart';
import 'package:inovact/features/notifications/domain/entities/notification_entity.dart';
import 'package:inovact/features/notifications/domain/repositories/notification_repository_interface.dart';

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
      return '${data.actor.firstName} has liked your project';
    } else if (data.entityTypeId == 2) {
      return '${data.actor.firstName} has commented on your project';
    } else if (data.entityTypeId == 6) {
      return '${data.actor.firstName} has liked your idea';
    } else if (data.entityTypeId == 7) {
      return '${data.actor.firstName} has commented on your idea';
    } else if (data.entityTypeId == 11) {
      return '${data.actor.firstName} has liked your thought';
    } else if (data.entityTypeId == 12) {
      return '${data.actor.firstName} has commented on your thought';
    } else if (data.entityTypeId == 16) {
      return '${data.actor.firstName} has sent you a connection request';
    } else if (data.entityTypeId == 17) {
      return '${data.actor.firstName} has accepted your connection request';
    } else if (data.entityTypeId == 21) {
      return 'Your request for joining the team PROJECT NAME is accepted';
    } else if (data.entityTypeId == 22) {
      return 'Document uploaded';
    } else if (data.entityTypeId == 23) {
      return 'You have a new joining request to your team';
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
}
