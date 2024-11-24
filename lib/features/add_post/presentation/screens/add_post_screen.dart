import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/core/common_widgets/svg_icon.dart';
import 'package:myapp/core/constants/app_colors.dart';
import 'package:myapp/core/extensions/responsive_ext.dart';
import 'package:myapp/features/add_post/presentation/controller/add_post_cubit.dart';
import 'package:myapp/features/add_post/presentation/widgets/progress_indicator.dart';

class Step1TitleScreen extends StatelessWidget {
  final TextEditingController titleController = TextEditingController();

  Step1TitleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Post"),
        elevation: 0,
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              color: Colors.white,
              elevation: 3,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    ProgressIndicatorWidget(
                      currentStep: 1,
                      numberOfSteps: 3,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Give your project a title",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: context.height * 0.6,
                      child: TextField(
                        controller: titleController,
                        decoration: const InputDecoration(
                          hintText: "Enter project title",
                          border: InputBorder.none,
                        ),
                        maxLength: 100,

                        //minLines: 30,
                        onChanged: (value) {
                          context.read<PostBloc>().add(UpdateTitleEvent(value));
                        },
                      ),
                    ),
                    //const Spacer(),
                  ],
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    SvgIconWidget(assetName: 'assets/gallery.svg'),
                    SizedBox(width: 20),
                    SvgIconWidget(assetName: 'assets/union.svg'),
                  ],
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.appButtonColors,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushNamed(
                        context, '/description'); // Navigate to the next screen
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: const Text("Next"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
