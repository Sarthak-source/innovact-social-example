import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:myapp/core/common_widgets/svg_icon.dart';
import 'package:myapp/features/add_post/presentation/controller/add_post_cubit.dart';
import 'package:myapp/features/add_post/presentation/widgets/next_button.dart';

class BottomPart extends StatelessWidget {
  final void Function()? onPressed;

  const BottomPart({
    super.key,
    required this.onPressed,
  });

  // Function to pick an image and update the state
  Future<void> _pickImage(BuildContext context) async {
    final picker = ImagePicker();

    // Allow multiple image selection
    final List<XFile> images = await picker.pickMultiImage();

    if (images.isNotEmpty) {
      // Convert the selected images to their paths
      final List<String> imagePaths =
          images.map((image) => image.path).toList();

      // Dispatch UpdateImageUrlEvent with the list of image paths
      context.read<PostBloc>().add(UpdateImageUrlEvent(imagePaths.cast<String>()));

    }
  }

  // Function to pick a link and update the state
  Future<void> _pickLink(BuildContext context) async {
    final TextEditingController linkController = TextEditingController();

    await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Enter Link"),
          content: TextField(
            controller: linkController,
            decoration: const InputDecoration(hintText: "Enter link URL"),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                if (linkController.text.isNotEmpty) {
                  // Dispatch UpdateLinkUrlEvent with the entered link
                  context
                      .read<PostBloc>()
                      .add(UpdateLinkUrlEvent(linkController.text));
                  Navigator.pop(context);
                }
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            // Image pick icon
            InkWell(
                onTap: () => _pickImage(context),
                child: SvgIconWidget(assetName: 'assets/gallery.svg')),
            const SizedBox(width: 20),
            // Link input icon
            InkWell(
              onTap: () => _pickLink(context),
              child: SvgIconWidget(assetName: 'assets/union.svg'),
            ),
          ],
        ),
        NextButton(
          onPressed: onPressed,
          //child: Text("Next"),
        ),
      ],
    );
  }
}
