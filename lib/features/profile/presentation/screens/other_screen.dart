// About Screen Widget

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/constants/enums.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_bloc.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_events.dart';
import 'package:inovact/features/add_post/presentation/screens/add_post_one_screen.dart';
import 'package:inovact/features/auth/presentation/controller/auth_bloc.dart';
import 'package:inovact/features/profile/presentation/controllers/profile_screen_cubit.dart';
import 'package:inovact/features/profile/presentation/controllers/profile_screen_state.dart';
import 'package:inovact/features/profile/presentation/widgets/post_card.dart';
import 'package:inovact/features/profile/presentation/widgets/shimmer_loader.dart';
import 'package:inovact/features/splash/presentation/screens/splash_screen.dart';

class ProjectsScreen extends StatelessWidget {
  final bool isOtherProfile;
  const ProjectsScreen({super.key, this.isOtherProfile = false});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileScreenCubit, ProfileScreenState>(
      builder: (context, state) {
        if (state.isLoading) {
          return MediaQuery.removePadding(
            removeTop: true,
            context: context,
            child: ListView.builder(
              itemCount: 5, // 5 ShimmerLoader widgets
              itemBuilder: (context, index) {
                return ShimmerLoader(); // Display ShimmerLoader for each item
              },
            ),
          );
        }
        if (state.error != null) {
          return Center(child: Text('Error: ${state.error}'));
        }
        if (state.projects.isEmpty) {
          return Center(child: Text('No projects available.'));
        }

        return MediaQuery.removePadding(
          removeTop: true,
          context: context,
          child: ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            itemCount: state.projects.length,
            itemBuilder: (context, index) {
              final project = state.projects[index];

              return PostCard(
                trailing: isOtherProfile
                    ? SizedBox()
                    : PopupMenuButton(itemBuilder: (ctx) {
                        return [
                          PopupMenuItem(
                            value: 'Edit',
                            child: Text('Edit'),
                            onTap: () {
                              // context
                              //     .read<PostBloc>()
                              //     .add(EditProjectEvent(data: project));
                              // Navigator.of(context).push(MaterialPageRoute(
                              //     builder: (ctx) => PostStepOne()));
                            },
                          ),
                          PopupMenuItem(
                            onTap: () {
                              showDialog(
                                  context: context,
                                  builder: (ctx) {
                                    return AlertDialog(
                                      backgroundColor: Colors.white,
                                      actionsAlignment:
                                          MainAxisAlignment.spaceAround,
                                      title: Text(
                                        'Are you sure you want to delete ?',
                                        style: TextStyle(fontSize: 20),
                                      ),
                                      content: Text(
                                        'Deleting a post will reduce your points',
                                        textAlign: TextAlign.center,
                                      ),
                                      actions: [
                                        ElevatedButton(
                                            onPressed: () {
                                              Navigator.of(context).pop();
                                            },
                                            child: Text('Cancel')),
                                        ElevatedButton(
                                            onPressed: () {
                                              context
                                                  .read<ProfileScreenCubit>()
                                                  .deleteProject(project.id);
                                              Navigator.of(context).pop();
                                            },
                                            child: Text('Delete',
                                                style: TextStyle(
                                                    color: Colors.red))),
                                      ],
                                    );
                                  });
                            },
                            value: 'Delete',
                            child: Text('Delete'),
                          ),
                        ];
                      }),
                project: project,
                onLike: () {
                  // Handle onLike logic here
                },
                onConnect: () {
                  // Handle onConnect logic here
                },
                onDisconnect: () {
                  // Handle onDisconnect logic here
                },
                showImage: true, // Set this as per your requirements
                type: PostType
                    .project, // Assuming PostType is an Enum defining post types
              );
            },
          ),
        );
      },
    );
  }
}

class IdeasScreen extends StatelessWidget {
  final bool isOtherProfile;
  const IdeasScreen({super.key, this.isOtherProfile = false});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileScreenCubit, ProfileScreenState>(
      builder: (context, state) {
        if (state.isLoading) {
          return MediaQuery.removePadding(
            removeTop: true,
            context: context,
            child: ListView.builder(
              itemCount: 5, // 5 ShimmerLoader widgets
              itemBuilder: (context, index) {
                return ShimmerLoader(); // Display ShimmerLoader for each item
              },
            ),
          );
        }
        if (state.error != null) {
          return Center(child: Text('Error: ${state.error}'));
        }
        if (state.ideas.isEmpty) {
          return Center(child: Text('No ideas available.'));
        }

        return MediaQuery.removePadding(
          removeTop: true,
          context: context,
          child: ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            itemCount: state.ideas.length,
            itemBuilder: (context, index) {
              final idea = state.ideas[index];

              return PostCard(
                trailing: isOtherProfile
                    ? SizedBox()
                    : PopupMenuButton(itemBuilder: (ctx) {
                        return [
                          PopupMenuItem(
                            value: 'Edit',
                            child: Text('Edit'),
                          ),
                          PopupMenuItem(
                            onTap: () {
                              showDialog(
                                  context: context,
                                  builder: (ctx) {
                                    return AlertDialog(
                                      backgroundColor: Colors.white,
                                      actionsAlignment:
                                          MainAxisAlignment.spaceAround,
                                      title: Text(
                                        'Are you sure you want to delete ?',
                                        style: TextStyle(fontSize: 20),
                                      ),
                                      content: Text(
                                        'Deleting a post will reduce your points',
                                        textAlign: TextAlign.center,
                                      ),
                                      actions: [
                                        ElevatedButton(
                                            onPressed: () {
                                              Navigator.of(context).pop();
                                            },
                                            child: Text('Cancel')),
                                        ElevatedButton(
                                            onPressed: () {
                                              context
                                                  .read<ProfileScreenCubit>()
                                                  .deleteIdea(idea.id);
                                              Navigator.of(context).pop();
                                            },
                                            child: Text('Delete',
                                                style: TextStyle(
                                                    color: Colors.red))),
                                      ],
                                    );
                                  });
                            },
                            value: 'Delete',
                            child: Text('Delete'),
                          ),
                        ];
                      }),
                project: idea,
                onLike: () {
                  // Handle onLike logic here
                },
                onConnect: () {
                  // Handle onConnect logic here (if needed)
                },
                onDisconnect: () {
                  // Handle onDisconnect logic here (if needed)
                },
                showImage: true, // Set this as per your requirements
                type: PostType
                    .idea, // Assuming PostType is an Enum for differentiating post types
              );
            },
          ),
        );
      },
    );
  }
}

class ThoughtsScreen extends StatelessWidget {
  final bool isOtherProfile;
  const ThoughtsScreen({super.key, this.isOtherProfile = false});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileScreenCubit, ProfileScreenState>(
      builder: (context, state) {
        if (state.isLoading) {
          return MediaQuery.removePadding(
            removeTop: true,
            context: context,
            child: ListView.builder(
              itemCount: 5, // 5 ShimmerLoader widgets
              itemBuilder: (context, index) {
                return ShimmerLoader(); // Display ShimmerLoader for each item
              },
            ),
          );
        }
        if (state.error != null) {
          return Center(child: Text('Error: ${state.error}'));
        }
        if (state.thoughts.isEmpty) {
          return Center(child: Text('No thoughts available.'));
        }

        return MediaQuery.removePadding(
          removeTop: true,
          context: context,
          child: ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            itemCount: state.thoughts.length,
            itemBuilder: (context, index) {
              final thought = state.thoughts[index];

              return PostCard(
                trailing: isOtherProfile
                    ? SizedBox()
                    : PopupMenuButton(itemBuilder: (ctx) {
                        return [
                          PopupMenuItem(
                            value: 'Edit',
                            child: Text('Edit'),
                          ),
                          PopupMenuItem(
                            onTap: () {
                              showDialog(
                                  context: context,
                                  builder: (ctx) {
                                    return AlertDialog(
                                      backgroundColor: Colors.white,
                                      actionsAlignment:
                                          MainAxisAlignment.spaceAround,
                                      title: Text(
                                        'Are you sure you want to delete ?',
                                        style: TextStyle(fontSize: 20),
                                      ),
                                      content: Text(
                                        'Deleting a post will reduce your points',
                                        textAlign: TextAlign.center,
                                      ),
                                      actions: [
                                        ElevatedButton(
                                            onPressed: () {
                                              Navigator.of(context).pop();
                                            },
                                            child: Text('Cancel')),
                                        ElevatedButton(
                                            onPressed: () {
                                              context
                                                  .read<ProfileScreenCubit>()
                                                  .deleteThought(thought.id);
                                              Navigator.of(context).pop();
                                            },
                                            child: Text('Delete',
                                                style: TextStyle(
                                                    color: Colors.red))),
                                      ],
                                    );
                                  });
                            },
                            value: 'Delete',
                            child: Text('Delete'),
                          ),
                        ];
                      }),
                project: thought,
                onLike: () {
                  // Handle onLike logic here
                },
                onConnect: () {
                  // Handle onConnect logic here (if needed)
                },
                onDisconnect: () {
                  // Handle onDisconnect logic here (if needed)
                },
                showImage: false, // Adjust image visibility if needed
                type: PostType.thought, // Assuming PostType for thoughts
              );
            },
          ),
        );
      },
    );
  }
}

// Placeholder for Projects Screen

// Dummy pages for each menu item (replace with actual pages)

class LogoutPage extends StatelessWidget {
  const LogoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    _logoutAndRedirect(context);
    return Scaffold(
      appBar: AppBar(title: Text("Logout")),
      body: Center(child: Text("Logging out... Please wait.")),
    );
  }

  Future<void> _logoutAndRedirect(BuildContext context) async {
    try {
      await FirebaseAuth.instance.signOut();
      await Future.delayed(Duration(seconds: 1));
      if (context.mounted) {
        context.read<AuthBloc>().logoutUser();
        context.read<ProfileCubit>().resetProfile();
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => WelcomeScreen()),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error logging out. Please try again.")),
        );
      }
    }
  }
}
