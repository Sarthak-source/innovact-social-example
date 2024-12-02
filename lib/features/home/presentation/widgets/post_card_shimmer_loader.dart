import 'package:flutter/material.dart';
import 'package:inovact/core/extensions/responsive_ext.dart';
import 'package:shimmer/shimmer.dart';

class PostCardShimmer extends StatelessWidget {
  const PostCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row shimmer
            Row(
              children: [
                Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: CircleAvatar(
                    backgroundColor: Colors.grey[300],
                    radius: 23,
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ShimmerBox(width: 100, height: 16),
                    const SizedBox(height: 4),
                    ShimmerBox(width: 70, height: 12),
                  ],
                ),
                const Spacer(),
                ShimmerBox(width: 60, height: 16),
              ],
            ),
            const SizedBox(height: 16),

            // Project description shimmer
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerBox(width: double.infinity, height: 16),
                const SizedBox(height: 8),
                ShimmerBox(width: double.infinity, height: 12),
                const SizedBox(height: 8),
                ShimmerBox(width: 80, height: 12),
                const SizedBox(height: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ShimmerBox(width: 80, height: 14),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6.0,
                      children: List.generate(
                        5,
                        (index) => Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ShimmerBox(
                              width: 90, height: 30, borderRadius: 15),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Optional image shimmer
            Center(
              child: ShimmerBox(
                width: context.width,
                height: 150,
                borderRadius: 8.0,
              ),
            ),
            const SizedBox(height: 16),

            // Footer shimmer
            Row(
              children: [
                ShimmerBox(width: 24, height: 24, borderRadius: 12),
                const SizedBox(width: 5),
                ShimmerBox(width: 20, height: 12),
                const Spacer(),
                ShimmerBox(width: 100, height: 36, borderRadius: 18),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ShimmerBox extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;

  const ShimmerBox({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = 4.0,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}
