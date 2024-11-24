import 'package:flutter/material.dart';
import 'package:myapp/core/common_widgets/svg_icon.dart';
import 'package:myapp/core/constants/app_colors.dart';

class DocumentsScreen extends StatelessWidget {
  const DocumentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Define a list of document items
    final List<Map<String, dynamic>> documents = [
      {
        'title': 'Pitch_deck4.pdf',
        'subtitle': '30 MB / 74 MB',
        'leading': CircularProgressIndicator(value: 0.59),
        'trailing': Icons.close,
        'in_progress': true,
      },
      {
        'title': 'Contentplan.doc',
        'subtitle': '12 KB',
        'leading': Icon(Icons.file_copy),
        'trailing': Icons.cloud_upload,
        'in_progress': false,
      },
      {
        'title': 'Picture_ss90.jpeg',
        'subtitle': '5.2 MB',
        'leading': Icon(Icons.image),
        'trailing': Icons.cloud_upload,
        'in_progress': false,
      },
    ];

    return Padding(
      padding: const EdgeInsets.only(top: 10, left: 15, right: 15),
      child: Column(
        children: [
          CustomPaint(
            painter: DottedBorderPainter(),
            child: Container(
              decoration: BoxDecoration(
                  color: Color(0xFFEFF5FF),
                  borderRadius: BorderRadius.all(Radius.circular(8))),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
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
                        Text('Upload any document upto 1GB'),
                      ],
                    ),
                    Spacer(),
                  ],
                ),
              ),
            ),
          ),
          // ListView.builder to generate the list dynamically
          ListView.builder(
            shrinkWrap: true, // Allow ListView to shrink wrap its content
            physics:
                NeverScrollableScrollPhysics(), // Prevent scrolling inside the ListView
            itemCount: documents.length,
            itemBuilder: (context, index) {
              final document = documents[index];
              return UploadCard(document: document);
            },
          ),
        ],
      ),
    );
  }
}

class UploadCard extends StatelessWidget {
  const UploadCard({
    super.key,
    required this.document,
    
  });

  final Map<String, dynamic> document;
  

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading:  Icon(Icons.insert_drive_file),
            title: Text(document['title'] ?? 'No title'),
            subtitle: Text(document['subtitle'] ?? 'No subtitle'),
            trailing: Icon(document['trailing'] ?? Icons.error),
          ),
          document['in_progress']!? LinearProgressIndicator():SizedBox.shrink()
        ],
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
