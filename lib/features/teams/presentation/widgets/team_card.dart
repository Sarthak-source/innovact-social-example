import 'package:flutter/material.dart';

class TeamCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String status;
  final List<String> avatars;
  final void Function()? onTap;

  const TeamCard({
    super.key,
    required this.imagePath,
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
                child: Image.network(
                  imagePath,
                  width: 110,
                  height: 110,
                  fit: BoxFit.cover,
                  errorBuilder: (BuildContext context, Object error,
                          StackTrace? stackTrace) {
                        return Image.asset('assets/place_holder_image.png',
                            fit: BoxFit.cover,
                            width: 110); // Error image if the loading fails
                      },
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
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
                              backgroundImage: NetworkImage(avatar),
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
