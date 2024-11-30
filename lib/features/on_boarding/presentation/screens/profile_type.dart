//import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/features/auth/presentation/widgets/project_indicator.dart';
import 'package:inovact/features/on_boarding/presentation/bloc/sign_up_cubit.dart';
import 'package:inovact/features/on_boarding/presentation/bloc/sign_up_state.dart';
import 'package:inovact/features/on_boarding/presentation/screens/enter_basic_details.dart';

class ProfileTypeScreen extends HookWidget {
  const ProfileTypeScreen({super.key, required this.uid});
  final String uid;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserProfileCubit, UserProfileState>(
        builder: (context, state) {
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: const Text("Select your profile type"),
          centerTitle: true,
          leading: IconButton(
            icon: SvgIconWidget(
              assetName: 'assets/back_icon.svg',
              size: 25,
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const ProgressIndicatorWidget(currentStep: 0),
              const SizedBox(height: 40),
              Expanded(
                child: ListView.builder(
                  itemCount:
                      context.read<UserProfileCubit>().profileOptions.length,
                  itemBuilder: (context, index) {
                    final profileOption =
                        context.read<UserProfileCubit>().profileOptions[index];
                    final isSelected = profileOption['value'] == state.role;
                    return GestureDetector(
                      onTap: () {
                        context
                            .read<UserProfileCubit>()
                            .selectProfileType(profileOption['value']);
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 16.0),
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.appButtonColors
                              : Colors.white,
                          borderRadius: BorderRadius.circular(12.0),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.2),
                              spreadRadius: 2,
                              blurRadius: 5,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: ListTile(
                          leading: Container(
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.3),
                                  blurRadius: 6,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: Text(
                              context
                                  .read<UserProfileCubit>()
                                  .profileOptions[index]['svgPath'],
                              style: TextStyle(fontSize: 24),
                            ),
                          ),
                          title: Text(
                            context
                                .read<UserProfileCubit>()
                                .profileOptions[index]["text"],
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: state.role.isEmpty
                    ? null
                    : () async {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BasicDetailsScreen(uid: uid),
                          ),
                        );
                      },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  backgroundColor: AppColors.appButtonColors,
                  minimumSize: const Size(double.infinity, 48),
                ),
                child: const Text(
                  "Continue",
                  style: TextStyle(color: Colors.white),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      );
    });
  }
}
