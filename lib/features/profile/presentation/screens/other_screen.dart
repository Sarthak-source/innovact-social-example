// About Screen Widget

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/features/Profile/presentation/controllers/Profile_state.dart';
import 'package:inovact/features/auth/presentation/controller/auth_bloc.dart';
import 'package:inovact/features/profile/presentation/controllers/profile_cubit.dart';
import 'package:inovact/features/profile/presentation/widgets/shimmer_loader.dart';
import 'package:inovact/features/splash/presentation/screens/splash_screen.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileScreenCubit, ProfileScreenState>(
      builder: (context, state) {
        if (state.isLoading) {
          return ShimmerLoader();
        }
        if (state.error != null) {
          return Center(child: Text('Error: ${state.error}'));
        }
        if (state.projects.isEmpty) {
          return Center(child: Text('No projects available.'));
        }

        return ListView.builder(
          itemCount: state.projects.length,
          itemBuilder: (context, index) {
            final project = state.projects[index];
            final user = project.user;
            return ListTile(
              leading: user?['avatar'] != null
                  ? CircleAvatar(backgroundImage: NetworkImage(user!['avatar']))
                  : CircleAvatar(child: Icon(Icons.person)),
              title: Text(project.title.toString()),
              subtitle: Text(project.description ?? 'No description'),
              trailing: Text('${user?['first_name']} ${user?['last_name']}'),
            );
          },
        );
      },
    );
  }
}

class IdeasScreen extends StatelessWidget {
  const IdeasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileScreenCubit, ProfileScreenState>(
      builder: (context, state) {
        if (state.isLoading) {
          return ShimmerLoader();
        }
        if (state.error != null) {
          return Center(child: Text('Error: ${state.error}'));
        }
        if (state.ideas.isEmpty) {
          return Center(child: Text('No ideas available.'));
        }

        return ListView.builder(
          itemCount: state.ideas.length,
          itemBuilder: (context, index) {
            final idea = state.ideas[index];
            final user = idea.user;
            return ListTile(
              leading: user?['avatar'] != null
                  ? CircleAvatar(backgroundImage: NetworkImage(user!['avatar']))
                  : CircleAvatar(child: Icon(Icons.person)),
              title: Text(idea.title.toString()),
              subtitle: Text(idea.description ?? 'No description'),
              trailing: Text('${user?['first_name']} ${user?['last_name']}'),
            );
          },
        );
      },
    );
  }
}

class ThoughtsScreen extends StatelessWidget {
  const ThoughtsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileScreenCubit, ProfileScreenState>(
      builder: (context, state) {
        if (state.isLoading) {
          return ShimmerLoader();
        }
        if (state.error != null) {
          return Center(child: Text('Error: ${state.error}'));
        }
        if (state.thoughts.isEmpty) {
          return Center(child: Text('No thoughts available.'));
        }

        return ListView.builder(
          itemCount: state.thoughts.length,
          itemBuilder: (context, index) {
            final thought = state.thoughts[index];
            final user = thought.user;
            return ListTile(
              leading: user?['avatar'] != null
                  ? CircleAvatar(backgroundImage: NetworkImage(user!['avatar']))
                  : CircleAvatar(child: Icon(Icons.person)),
              title: Text(thought.description ?? 'No description'),
              trailing: Text('${user?['first_name']} ${user?['last_name']}'),
            );
          },
        );
      },
    );
  }
}

// Placeholder for Projects Screen

// Dummy pages for each menu item (replace with actual pages)
class DeactivateAccountPage extends StatelessWidget {
  const DeactivateAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Deactivate Account")),
      body: Center(child: Text("Deactivate Account Page")),
    );
  }
}

class DeleteAccountPage extends StatelessWidget {
  const DeleteAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Delete Account")),
      body: Center(child: Text("Delete Account Page")),
    );
  }
}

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
