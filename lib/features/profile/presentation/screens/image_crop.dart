import 'package:crop_your_image/crop_your_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

class CropSample extends StatefulWidget {
  const CropSample({super.key});

  @override
  CropSampleState createState() => CropSampleState();
}

class CropSampleState extends State<CropSample> {
  final _cropController = CropController();
  Uint8List _imageDataList = Uint8List.fromList([]);
  var _loadingImage = false;
  var _isThumbnail = false;
  var _isCropping = false;
  var _isCircleUi = false;
  Uint8List? _croppedData;
  var _statusText = '';
  var _isOverlayActive = true;
  var _undoEnabled = false;
  var _redoEnabled = false;

  @override
  void initState() {
    _loadAllImages();
    super.initState();
  }

  Future<void> _loadAllImages() async {
    setState(() {
      _loadingImage = true;
    });

   Uint8List? l= await _pickImage();
    
      _imageDataList=l!;
    
    setState(() {
      _loadingImage = false;
    });
  }

  

  Future<Uint8List?> _pickImage() async {
  final ImagePicker picker = ImagePicker();
  final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery); // Pick a single image
  
  if (pickedFile == null) {
    return null; // Return null if no image is selected
  }
  
  final Uint8List imageData = await pickedFile.readAsBytes(); // Read the image as bytes
  return imageData; // Return the image data
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Center(
          child: Visibility(
            visible: !_loadingImage && !_isCropping,
            replacement: const CircularProgressIndicator(),
            child: Column(
              children: [
                Expanded(
                  child: Visibility(
                    visible: _croppedData == null,
                    replacement: Center(
                      child: _croppedData == null
                          ? SizedBox.shrink()
                          : Image.memory(_croppedData!),
                    ),
                    child: Stack(
                      children: [
                        if (_imageDataList.isNotEmpty) ...[
                          Crop(
                            willUpdateScale: (newScale) => newScale < 5,
                            controller: _cropController,
                            image: _imageDataList,
                            onCropped: (result) {
                              switch (result) {
                                case CropSuccess(:final croppedImage):
                                  _croppedData = croppedImage;
                                case CropFailure(:final cause):
                                  showDialog(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: Text('Error'),
                                      content:
                                          Text('Failed to crop image: ${cause}'),
                                      actions: [
                                        TextButton(
                                            onPressed: () =>
                                                Navigator.pop(context),
                                            child: Text('OK')),
                                      ],
                                    ),
                                  );
                              }
                              setState(() => _isCropping = false);
                            },
                            withCircleUi: _isCircleUi,
                            onStatusChanged: (status) => setState(() {
                              _statusText = <CropStatus, String>{
                                    CropStatus.nothing: 'Crop has no image data',
                                    CropStatus.loading:
                                        'Crop is now loading given image',
                                    CropStatus.ready: 'Crop is now ready!',
                                    CropStatus.cropping:
                                        'Crop is now cropping image',
                                  }[status] ??
                                  '';
                            }),
                            maskColor: _isThumbnail ? Colors.white : null,
                            cornerDotBuilder: (size, edgeAlignment) =>
                                const SizedBox.shrink(),
                            interactive: true,
                            fixCropRect: true,
                            radius: 20,
                            initialRectBuilder: InitialRectBuilder.withBuilder(
                              (viewportRect, imageRect) {
                                return Rect.fromLTRB(
                                  viewportRect.left + 24,
                                  viewportRect.top + 24,
                                  viewportRect.right - 24,
                                  viewportRect.bottom - 24,
                                );
                              },
                            ),
                            onHistoryChanged: (history) => setState(() {
                              _undoEnabled = history.undoCount > 0;
                              _redoEnabled = history.redoCount > 0;
                            }),
                            overlayBuilder: _isOverlayActive
                                ? (context, rect) {
                                    final overlay = CustomPaint(
                                      painter: GridPainter(),
                                    );
                                    return _isCircleUi
                                        ? ClipOval(
                                            child: overlay,
                                          )
                                        : overlay;
                                  }
                                : null,
                          ),
                          IgnorePointer(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Container(
                                decoration: BoxDecoration(
                                  border:
                                      Border.all(width: 4, color: Colors.white),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                            ),
                          ),
                        ],
                        Positioned(
                          right: 16,
                          bottom: 16,
                          child: GestureDetector(
                            onTapDown: (_) => setState(() => _isThumbnail = true),
                            onTapUp: (_) => setState(() => _isThumbnail = false),
                            child: CircleAvatar(
                              backgroundColor: _isThumbnail
                                  ? Colors.blue.shade50
                                  : Colors.blue,
                              child: Center(
                                child: Icon(Icons.crop_free_rounded),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (_croppedData == null)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              icon: Icon(Icons.crop_7_5),
                              onPressed: () {
                                _isCircleUi = false;
                                _cropController.aspectRatio = 16 / 4;
                              },
                            ),
                            IconButton(
                              icon: Icon(Icons.crop_16_9),
                              onPressed: () {
                                _isCircleUi = false;
                                _cropController.aspectRatio = 16 / 9;
                              },
                            ),
                            IconButton(
                              icon: Icon(Icons.crop_5_4),
                              onPressed: () {
                                _isCircleUi = false;
                                _cropController.aspectRatio = 4 / 3;
                              },
                            ),
                            IconButton(
                              icon: Icon(Icons.crop_square),
                              onPressed: () {
                                _isCircleUi = false;
                                _cropController
                                  ..withCircleUi = false
                                  ..aspectRatio = 1;
                              },
                            ),
                            IconButton(
                                icon: Icon(Icons.circle),
                                onPressed: () {
                                  _isCircleUi = true;
                                  _cropController.withCircleUi = true;
                                }),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Show Grid'),
                            Switch(
                              value: _isOverlayActive,
                              onChanged: (value) {
                                setState(() {
                                  _isOverlayActive = value;
                                });
                              },
                            )
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              onPressed: _undoEnabled
                                  ? () => _cropController.undo()
                                  : null,
                              child: Text('UNDO'),
                            ),
                            const SizedBox(width: 16),
                            ElevatedButton(
                              onPressed: _redoEnabled
                                  ? () => _cropController.redo()
                                  : null,
                              child: Text('REDO'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _isCropping = true;
                              });
                              _isCircleUi
                                  ? _cropController.cropCircle()
                                  : _cropController.crop();
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              child: Text('CROP IT!'),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 16),
                Text(_statusText),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:crop_your_image/crop_your_image.dart';

// class CropSample extends HookWidget {
//   const CropSample({super.key});

//   Future<Uint8List?> _pickImage() async {
//     final ImagePicker picker = ImagePicker();
//     final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);
//     if (pickedFile == null) return null;
//     return await pickedFile.readAsBytes();
//   }

//   @override
//   Widget build(BuildContext context) {
//     CropController cropController=CropController();
//     final imageData = useState<Uint8List?>(null);
//     final croppedData = useState<Uint8List?>(null);
//     final isLoadingImage = useState(false);
//     final isCropping = useState(false);
//     final isThumbnail = useState(false);
//     final isCircleUi = useState(false);
//     final statusText = useState('');
//     final isOverlayActive = useState(true);
//     final undoEnabled = useState(false);
//     final redoEnabled = useState(false);

//     useEffect(() {
//      cropController= CropController();
//       isLoadingImage.value = true;
//       _pickImage().then((data) {
//         imageData.value = data;
//         isLoadingImage.value = false;
//       });
//       return null;
//     }, []);

//     return Scaffold(
//       body: SizedBox(
//         width: double.infinity,
//         height: double.infinity,
//         child: Center(
//           child: Visibility(
//             visible: !isLoadingImage.value && !isCropping.value,
//             replacement: const CircularProgressIndicator(),
//             child: Column(
//               children: [
//                 Expanded(
//                   child: Visibility(
//                     visible: croppedData.value == null,
//                     replacement: Center(
//                       child: croppedData.value == null
//                           ? const SizedBox.shrink()
//                           : Image.memory(croppedData.value!),
//                     ),
//                     child: Stack(
//                       children: [
//                         if (imageData.value != null) ...[
//                           Crop(
//                             willUpdateScale: (newScale) => newScale < 5,
//                             controller: cropController,
//                             image: imageData.value!,
//                             onCropped: (result) {
//                               if (result is CropSuccess) {
//                                 croppedData.value = result.croppedImage;
//                               } else if (result is CropFailure) {
//                                 showDialog(
//                                   context: context,
//                                   builder: (context) => AlertDialog(
//                                     title: const Text('Error'),
//                                     content: Text('Failed to crop image: ${result.cause}'),
//                                     actions: [
//                                       TextButton(
//                                         onPressed: () => Navigator.pop(context),
//                                         child: const Text('OK'),
//                                       ),
//                                     ],
//                                   ),
//                                 );
//                               }
//                               isCropping.value = false;
//                             },
//                             withCircleUi: isCircleUi.value,
//                             onStatusChanged: (status) {
//                               statusText.value = <CropStatus, String>{
//                                 CropStatus.nothing: 'Crop has no image data',
//                                 CropStatus.loading: 'Crop is now loading given image',
//                                 CropStatus.ready: 'Crop is now ready!',
//                                 CropStatus.cropping: 'Crop is now cropping image',
//                               }[status] ??
//                                   '';
//                             },
//                             maskColor: isThumbnail.value ? Colors.white : null,
//                             cornerDotBuilder: (size, edgeAlignment) => const SizedBox.shrink(),
//                             interactive: true,
//                             fixCropRect: true,
//                             radius: 20,
//                             initialRectBuilder: InitialRectBuilder.withBuilder(
//                               (viewportRect, imageRect) {
//                                 return Rect.fromLTRB(
//                                   viewportRect.left + 24,
//                                   viewportRect.top + 24,
//                                   viewportRect.right - 24,
//                                   viewportRect.bottom - 24,
//                                 );
//                               },
//                             ),
//                             onHistoryChanged: (history) {
//                               undoEnabled.value = history.undoCount > 0;
//                               redoEnabled.value = history.redoCount > 0;
//                             },
//                             overlayBuilder: isOverlayActive.value
//                                 ? (context, rect) {
//                                     final overlay = CustomPaint(
//                                       painter: GridPainter(),
//                                     );
//                                     return isCircleUi.value
//                                         ? ClipOval(child: overlay)
//                                         : overlay;
//                                   }
//                                 : null,
//                           ),
//                           IgnorePointer(
//                             child: Padding(
//                               padding: const EdgeInsets.all(24),
//                               child: Container(
//                                 decoration: BoxDecoration(
//                                   border: Border.all(width: 4, color: Colors.white),
//                                   borderRadius: BorderRadius.circular(20),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                         Positioned(
//                           right: 16,
//                           bottom: 16,
//                           child: GestureDetector(
//                             onTapDown: (_) => isThumbnail.value = true,
//                             onTapUp: (_) => isThumbnail.value = false,
//                             child: CircleAvatar(
//                               backgroundColor: isThumbnail.value
//                                   ? Colors.blue.shade50
//                                   : Colors.blue,
//                               child: const Center(
//                                 child: Icon(Icons.crop_free_rounded),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 if (croppedData.value == null)
//                   Padding(
//                     padding: const EdgeInsets.all(16),
//                     child: Column(
//                       children: [
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             IconButton(
//                               icon: const Icon(Icons.crop_7_5),
//                               onPressed: () {
//                                 isCircleUi.value = false;
//                                 cropController.aspectRatio = 16 / 4;
//                               },
//                             ),
//                             IconButton(
//                               icon: const Icon(Icons.crop_16_9),
//                               onPressed: () {
//                                 isCircleUi.value = false;
//                                 cropController.aspectRatio = 16 / 9;
//                               },
//                             ),
//                             IconButton(
//                               icon: const Icon(Icons.crop_5_4),
//                               onPressed: () {
//                                 isCircleUi.value = false;
//                                 cropController.aspectRatio = 4 / 3;
//                               },
//                             ),
//                             IconButton(
//                               icon: const Icon(Icons.crop_square),
//                               onPressed: () {
//                                 isCircleUi.value = false;
//                                 cropController
//                                   ..withCircleUi = false
//                                   ..aspectRatio = 1;
//                               },
//                             ),
//                             IconButton(
//                               icon: const Icon(Icons.circle),
//                               onPressed: () {
//                                 isCircleUi.value = true;
//                                 cropController.withCircleUi = true;
//                               },
//                             ),
//                           ],
//                         ),
//                         Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             const Text('Show Grid'),
//                             Switch(
//                               value: isOverlayActive.value,
//                               onChanged: (value) => isOverlayActive.value = value,
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 16),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             ElevatedButton(
//                               onPressed: undoEnabled.value
//                                   ? () => cropController.undo()
//                                   : null,
//                               child: const Text('UNDO'),
//                             ),
//                             const SizedBox(width: 16),
//                             ElevatedButton(
//                               onPressed: redoEnabled.value
//                                   ? () => cropController.redo()
//                                   : null,
//                               child: const Text('REDO'),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 16),
//                         SizedBox(
//                           width: double.infinity,
//                           child: ElevatedButton(
//                             onPressed: () {
//                               isCropping.value = true;
//                               isCircleUi.value
//                                   ? cropController.cropCircle()
//                                   : cropController.crop();
//                             },
//                             child: const Padding(
//                               padding: EdgeInsets.symmetric(vertical: 16),
//                               child: Text('CROP IT!'),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 const SizedBox(height: 16),
//                 Text(statusText.value),
//                 const SizedBox(height: 16),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }


class GridPainter extends CustomPainter {
  final divisions = 2;
  final strokeWidth = 1.0;
  final Color color = Colors.black54;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..strokeWidth = strokeWidth
      ..color = color;

    final spacing = size / (divisions + 1);
    for (var i = 1; i < divisions + 1; i++) {
      // draw vertical line
      canvas.drawLine(
        Offset(spacing.width * i, 0),
        Offset(spacing.width * i, size.height),
        paint,
      );

      // draw horizontal line
      canvas.drawLine(
        Offset(0, spacing.height * i),
        Offset(size.width, spacing.height * i),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(GridPainter oldDelegate) => false;
}


