import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/extensions/responsive_ext.dart';
import 'package:inovact/features/teams/presentation/controllers/teams_cubit.dart';
import 'package:inovact/features/teams/presentation/controllers/teams_state.dart';

class UploadCard extends StatelessWidget {
  const UploadCard({
    super.key,
    required this.documentId,
    required this.document,
  });

  final Map<String, dynamic> document;
  final int documentId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TeamsCubit, TeamsState>(builder: (context, state) {
      return Card(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgIconWidget(
                assetName: document['leading'],
                size: 55,
                filterColor: false,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        SizedBox(
                          width: context.width * 0.5,
                          child: Text(
                            document['title'] ?? 'No title',
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w500),
                          ),
                        ),
                        if (document['in_progress']!)
                          Transform.scale(
                            scale: 1.3,
                            child: SvgIconWidget(
                              assetName: 'assets/cloud_cancel.svg',
                              filterColor: false,
                            ),
                          ),
                      ],
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 5),
                            SizedBox(
                              width: context.width * 0.4,
                              child: Text(
                                document['subtitle'] ?? 'No subtitle',
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w300,
                                  color: Color(0xFF857E95),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          width: context.width * 0.15,
                          height: 20,
                          child: !document['in_progress']
                              ? Row(
                                  children: [
                                    Transform.scale(
                                      scale: 1.3,
                                      child: SvgIconWidget(
                                        assetName: 'assets/remove_cloud.svg',
                                        filterColor: false,
                                        onTap: () {},
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Transform.scale(
                                      scale: 1.3,
                                      child: SvgIconWidget(
                                        assetName: 'assets/download_cloud.svg',
                                        filterColor: false,
                                        onTap: () {
                                          context
                                              .read<TeamsCubit>()
                                              .downloadDocument(documentId);
                                        },
                                      ),
                                    ),
                                  ],
                                )
                              : const SizedBox.shrink(),
                        ),
                      ],
                    ),
                    if (document['in_progress']!)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          children: [
                            Expanded(
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                height: 8,
                                width: document['progress'] != null
                                    ? MediaQuery.of(context).size.width *
                                        0.6 *
                                        document['progress']
                                    : 0,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF3ACCED),
                                      Color(0xFF006FFF),
                                      Color(0xFFE3E3ED),
                                    ],
                                    stops: [0.3, 0.5, 0.3],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              '${(document['progress'] ?? 0) * 100}%', // Display percentage
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w300,
                                color: Color(0xFF857E95),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
