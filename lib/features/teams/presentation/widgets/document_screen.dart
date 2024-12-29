import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/utils/snackbar.dart';
import 'package:inovact/features/teams/domain/entities/teams.dart';
import 'package:inovact/features/teams/presentation/controllers/teams_cubit.dart';
import 'package:inovact/features/teams/presentation/controllers/teams_state.dart';
import 'package:inovact/features/teams/presentation/widgets/upload_card.dart';
import 'package:inovact/features/teams/presentation/widgets/upload_custom_paint.dart';

class DocumentsScreen extends HookWidget {
  final int teamId;
  final List<TeamDocument> documents;
  const DocumentsScreen(
      {super.key, required this.documents, required this.teamId});

  @override
  Widget build(BuildContext context) {
    final teamCubit = BlocProvider.of<TeamsCubit>(context);
    final documentItems =
        useState<List<Map<String, dynamic>>>(documents.map((document) {
      return {
        'id': document.id,
        'title': document.name ?? 'No Name',
        'subtitle': 'Uploaded at: ${document.uploadedAt ?? 'N/A'}',
        'leading': 'assets/document_one.svg',
        'progress': null,
        'in_progress': false,
      };
    }).toList());

    // Function to pick a file and upload
    Future<void> pickAndUploadFile(int teamId) async {
      // Pick a file using file picker
      FilePickerResult? result = await FilePicker.platform.pickFiles();
      if (result != null) {
        // Get the file path
        File file = File(result.files.single.path!);

        // Mark document as in progress
        documentItems.value.add({
          'title': file.uri.pathSegments.last,
          'subtitle': 'Uploading...',
          'leading': 'assets/document_one.svg',
          'progress': 0.0,
          'in_progress': true,
        });

        // Start uploading and track progress
        teamCubit.uploadDocument(teamId, file, (progress) {
          // Update the progress of the document being uploaded
          documentItems.value = documentItems.value.map((doc) {
            if (doc['in_progress'] == true) {
              doc['progress'] = progress;
            }
            return doc;
          }).toList();
        }).then((_) {
          // Once upload is complete, mark as not in progress
          documentItems.value = documentItems.value.map((doc) {
            if (doc['in_progress'] == true) {
              doc['in_progress'] = false;
              doc['subtitle'] = 'Uploaded successfully';
            }
            return doc;
          }).toList();
        });
      } else {
        // User canceled the picker
        if (context.mounted) {
          showSnackbar('No file selected', context);
        }
      }
    }

    return BlocBuilder<TeamsCubit, TeamsState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.only(top: 10, left: 15, right: 15),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    // Trigger file picker and upload
                    pickAndUploadFile(teamId);
                  },
                  child: CustomPaint(
                    painter: DottedBorderPainter(),
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Color(0xFFEFF5FF),
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SvgIconWidget(
                              assetName: 'assets/cloud_arrow_up.svg',
                              color: AppColors.appButtonColors,
                              size: 60,
                            ),
                            const SizedBox(width: 20),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Add attachment',
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.appButtonColors),
                                ),
                                // const Spacer(),

                                Text('Upload any document upto 1GB'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                // Render document items
                documentItems.value.isEmpty
                    ? const Center(child: Text('No documents available'))
                    : MediaQuery.removePadding(
                        removeTop: true,
                        context: context,
                        child: ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: documentItems.value.length,
                          itemBuilder: (context, index) {
                            final document = documentItems.value[index];
                            return UploadCard(
                              document: document,
                              documentId: document['id'] ?? 0,
                            );
                          },
                        ),
                      ),
              ],
            ),
          ),
        );
      },
    );
  }
}
