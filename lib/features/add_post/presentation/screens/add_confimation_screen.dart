import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hotspot/hotspot.dart';
import 'package:inovact/core/common_widgets/custom_bottom_nav_bar.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_bloc.dart';
import 'package:inovact/features/add_post/presentation/widgets/post_container.dart';
import 'package:inovact/features/add_post/presentation/widgets/progress_indicator.dart';

class ConfirmationScreen extends HookWidget {
  const ConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<PostBloc>().state;

    final progress = useState(0.0);

    // Animate progress over 5 seconds
    useEffect(() {
      final timer = Future.delayed(const Duration(seconds: 3), () {
        if (context.mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => HotspotProvider(child: const BottomBar())),
          );
        }
      });

      // Update progress periodically
      final ticker = Stream.periodic(const Duration(milliseconds: 50), (tick) {
        return (tick + 1) * 0.01; // Increment progress by 1% every 50ms
      }).take(100).listen((value) {
        progress.value = value; // Update the progress value
      });

      return () {
        timer.ignore(); // Ignore the timer if the widget is disposed
        ticker.cancel(); // Cancel the ticker stream
      };
    }, []);

    return Scaffold(
      backgroundColor: Color(0xFFF4F4F4),
      appBar: AppBar(
        title: const Text("Post"),
        centerTitle: false,
        leadingWidth: 10,
        leading: SizedBox.shrink(),
        elevation: 0,
        backgroundColor: Color(0xFFF4F4F4),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: PostContainer(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.chevron_left, size: 28),
                      padding: EdgeInsets.zero,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => HotspotProvider(child: BottomBar())),
                        );

                        // Navigator.pop(context);
                        // context
                        //     .read<PostBloc>()
                        //     .add(UpdateStepEvent(0));
                      },
                    ),
                  ],
                ),
                Hero(
                  tag: 'step',
                  child: ProgressIndicatorWidget(
                    currentStep: state.currentStep,
                    numberOfSteps: state.numberOfSteps,
                  ),
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(
                    children: [
                      Image.asset('assets/confirmation_image.png', height: 150),
                      const SizedBox(height: 20),
                      const Text(
                        "Boom! Your project is live and ready to shine ✨",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 10),
                      const Text(
                        "Now sit back and let the world catch up",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                  child: LinearProgressIndicator(
                    minHeight: 5, // Adjust height if needed
                    value: progress.value, // Dynamic progress value
                    color: AppColors.appButtonColors, // Primary color
                    backgroundColor: Colors.grey, // Background color
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                ),
                Spacer(flex: 3),
                // const SizedBox(height: 20),
                // Text("Project Title: ${state.title}"),
                // Text("Description: ${state.description}"),
                // Text("Keywords: ${state.keywords.join(', ')}"),
                // Text("Status: ${state.status}"),
                // Text("Role: ${state.teamRole}"),
                // Text("Mentor Skills: ${state.mentorSkills}"),
                // const Spacer(),
                // ElevatedButton(
                //   onPressed: () {
                //     // Final post action
                //   },
                //   child: const Text("Post"),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
