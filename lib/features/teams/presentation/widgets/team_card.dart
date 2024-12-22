import 'package:flutter/material.dart';

class TeamCard extends StatelessWidget {
  final String? imagePath; // Nullable for dynamic image support
  final String title;
  final String status;
  final List<String> avatars;
  final void Function()? onTap;

  const TeamCard({
    super.key,
    this.imagePath,
    required this.title,
    required this.status,
    required this.avatars,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: imagePath != null && imagePath!.isNotEmpty
                    ? Image.network(
                        imagePath!,
                        width: 110,
                        height: 110,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Image.asset(
                            'assets/placeholder_image.png',
                            width: 110,
                            height: 110,
                            fit: BoxFit.cover,
                          );
                        },
                      )
                    : Image.asset(
                        'assets/placeholder_image.png',
                        width: 110,
                        height: 110,
                        fit: BoxFit.cover,
                      ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Project status: $status',
                      style: TextStyle(color: Colors.grey),
                    ),
                    SizedBox(height: 8),
                    SizedBox(
                      height: 24,
                      child: Stack(
                        children: avatars.asMap().entries.map((entry) {
                          int index = entry.key;
                          String avatar = entry.value;
                          return Positioned(
                            left: index * 15.0,
                            child: CircleAvatar(
                              radius: 12,
                              backgroundImage: avatar.isNotEmpty
                                  ? NetworkImage(avatar)
                                  : AssetImage('assets/placeholder_image.png')
                                      as ImageProvider,
                              onBackgroundImageError: (exception, stackTrace) {
                                // Errors can be logged, but not replaced here
                              },
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
