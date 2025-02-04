import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/features/notifications/presentation/controller/notification_bloc.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  void initState() {
    super.initState();
    context.read<NotificationBloc>().add(LoadNotifications());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: BlocBuilder<NotificationBloc, NotificationState>(
          builder: (context, state) {
            if (state is NotificationLoading) {
              return Center(child: CircularProgressIndicator());
            } else if (state is NotificationLoaded) {
              return ListView.separated(
                  itemBuilder: (context, index) {
                    final data = state.notifications[index];
                    return ListTile(
                      leading: CachedNetworkImage(
                        imageUrl: data.actor.avatar,
                        imageBuilder: (context, imageProvider) => CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.white,
                          backgroundImage: imageProvider,
                        ),
                        placeholder: (context, url) => CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.white,
                          child: CupertinoActivityIndicator(),
                        ),
                        errorWidget: (context, url, error) => CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.notifications,
                            size: 30,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      title: Text(
                        context
                            .read<NotificationBloc>()
                            .getNotificationName(data),
                        style: const TextStyle(
                          fontWeight: FontWeight.w300,
                          fontSize: 16,
                        ),
                      ),
                      // trailing: CircleAvatar(
                      //   radius: 3,
                      //   backgroundColor: Colors.blue,
                      // ),
                      onTap: () async {
                        context
                            .read<NotificationBloc>()
                            .handleNotificationTapAction(data, context);
                      },
                    );
                  },
                  separatorBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Divider(
                        thickness: 0.5,
                      ),
                    );
                  },
                  itemCount: state.notifications.length);
            } else if (state is NotificationEmpty) {
              return Center(child: Text('No notifications'));
            } else {
              return Center(child: Text('Error loading notifications'));
            }
          },
        ),
      ),
    );
  }
}
