import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/features/teams/domain/entities/teams.dart';
import 'package:inovact/features/teams/presentation/widgets/upload_card.dart';

class DocumentsScreen extends HookWidget {
  final List<TeamDocument> documents;
  const DocumentsScreen({super.key, required this.documents});

  @override
  Widget build(BuildContext context) {
    // Use the hook to manage the list of documents
    final documentItems =
        useState<List<Map<String, dynamic>>>(documents.map((document) {
      return {
        'title': document.name ?? 'No Name',
        'subtitle': 'Uploaded at: ${document.uploadedAt ?? 'N/A'}',
        'leading':
            'assets/document_one.svg', // You can change the icon as needed
        'in_progress': false, // Modify this based on actual conditions
      };
    }).toList());

    void addDocumentInProgress() {
      // Add a document with 'in_progress' set to true
      documentItems.value = [
        ...documentItems.value,
        {
          'title': 'New Document', // You can adjust this as needed
          'subtitle': 'Uploading...',
          'leading':
              'assets/document_one.svg', // You can change the icon as needed
          'in_progress': true,
        }
      ];
    }

    return Padding(
      padding: const EdgeInsets.only(top: 10, left: 15, right: 15),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: addDocumentInProgress, // Add document when pressed
              child: CustomPaint(
                painter: DottedBorderPainter(),
                child: Container(
                  decoration: BoxDecoration(
                      color: Color(0xFFEFF5FF),
                      borderRadius: BorderRadius.all(Radius.circular(8))),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SvgIconWidget(
                          assetName: 'assets/cloud_arrow_up.svg',
                          color: AppColors.appButtonColors,
                          size: 60,
                        ),
                        SizedBox(width: 20),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Add attachment'),
                            Text('Upload any document up to 1GB'),
                          ],
                        ),
                        Spacer(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            // Conditional rendering if documentItems is empty
            documentItems.value.isEmpty
                ? Center(
                    child: Text('No documents available'),
                  )
                : Transform.translate(
                    offset: Offset(0, -55),
                    child: ListView.builder(
                      shrinkWrap:
                          true, // Allow ListView to shrink wrap its content
                      physics:
                          NeverScrollableScrollPhysics(), // Prevent scrolling inside the ListView
                      itemCount: documentItems.value.length,
                      itemBuilder: (context, index) {
                        final document = documentItems.value[index];
                        return UploadCard(document: document);
                      },
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}

class DottedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = AppColors.appButtonColors
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    const double dashWidth = 3.0;
    const double dashSpace = 5.0;
    double startX = 3;

    // Top side
    while (startX < size.width - 5) {
      canvas.drawLine(
        Offset(startX, 0),
        Offset(startX + dashWidth, 0),
        paint,
      );
      startX += dashWidth + dashSpace;
    }

    // Right side
    double startY = 3;
    while (startY < size.height - 3) {
      canvas.drawLine(
        Offset(size.width, startY),
        Offset(size.width, startY + dashWidth),
        paint,
      );
      startY += dashWidth + dashSpace;
    }

    // Bottom side
    startX = 3;
    while (startX < size.width - 3) {
      canvas.drawLine(
        Offset(startX, size.height),
        Offset(startX + dashWidth, size.height),
        paint,
      );
      startX += dashWidth + dashSpace;
    }

    // Left side
    startY = 3;
    while (startY < size.height - 1) {
      canvas.drawLine(
        Offset(0, startY),
        Offset(0, startY + dashWidth),
        paint,
      );
      startY += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
