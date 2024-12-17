import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/utils/snackbar.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_bloc.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_events.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_state.dart';

class ShareProjectButton extends StatelessWidget {
  const ShareProjectButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PostBloc, PostState>(
      builder: (context, state) {
        return PopupMenuButton<String>(
          onSelected: (value) {
            // Handle the selected option
            BlocProvider.of<PostBloc>(context).add(UpdateTypeEvent(value));
            showSnackbar('Selected: $value', context);
          },
          itemBuilder: (BuildContext context) => [
            PopupMenuItem(value: 'Idea', child: Text('Idea')),
            PopupMenuItem(value: 'Thought', child: Text('Thought')),
            PopupMenuItem(value: 'Project', child: Text('Project')),
          ],
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Share a ${state.type}',
                  style: TextStyle(fontSize: 16.0, color: Colors.black),
                ),
                Icon(
                  Icons.arrow_drop_down,
                  color: Colors.black,
                ),
              ],
            ),
          ),
        );
      }
    );
  }
}
