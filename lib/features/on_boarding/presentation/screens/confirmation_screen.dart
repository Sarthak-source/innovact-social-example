import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hotspot/hotspot.dart';
import 'package:inovact/core/common_widgets/custom_bottom_nav_bar.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';

class ConfirmationScreen extends HookWidget {
  const ConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Progress notifier to control LinearProgressIndicator
    final progress = useState(0.0);

    // Animate progress over 5 seconds
    useEffect(() {
      final timer = Future.delayed(const Duration(seconds: 5), () {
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
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: SvgIconWidget(
            assetName: 'assets/back_icon.svg',
            size: 25,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/confirmation_image.png', height: 150),
              const SizedBox(height: 20),
              const Text(
                "🎉 You're Officially In!",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Text(
                "Your profile is now live and kicking!",
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              LinearProgressIndicator(
                minHeight: 5, // Adjust height if needed
                value: progress.value, // Dynamic progress value
                color: AppColors.appButtonColors, // Primary color
                backgroundColor: Colors.grey, // Background color
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
