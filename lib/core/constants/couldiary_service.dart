import 'package:cloudinary/cloudinary.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class CloudinaryService {
  // Load .env variables
  final String cloudName = dotenv.env['CLOUDINARY_CLOUD_NAME'] ?? 'your_cloud_name';
  final String apiKey = dotenv.env['CLOUDINARY_API_KEY'] ?? 'your_api_key';
  final String apiSecret = dotenv.env['CLOUDINARY_API_SECRET'] ?? 'your_api_secret';

  final Cloudinary cloudinary;

  CloudinaryService()
      : cloudinary = Cloudinary.signedConfig(
          cloudName: dotenv.env['CLOUDINARY_CLOUD_NAME'] ?? 'your_cloud_name',
          apiKey: dotenv.env['CLOUDINARY_API_KEY'] ?? 'your_api_key',
          apiSecret: dotenv.env['CLOUDINARY_API_SECRET'] ?? 'your_api_secret',
        );

  Future<String> uploadImageToCloudinary({
    required String filePath,  // The path of the file to be uploaded
    required String filename,   // The name of the file as it will appear in Cloudinary
    
  }) async {
    try {
      final response = await cloudinary.upload(
        file: filePath,   // Pass the file path as a string
        fileName: filename, // Provide the filename
        
        resourceType: CloudinaryResourceType.image,
      );

      if (response.isSuccessful) {
        final secureUrl = response.secureUrl;
        if (secureUrl == null || secureUrl.isEmpty) {
          throw Exception('Uploaded image URL is null or empty');
        }
        if (kDebugMode) {
          print('Upload successful! Image URL: $secureUrl');
        }
        return secureUrl; // Return the secure URL
      } else {
        if (kDebugMode) {
          print('Upload failed: ${response.error}');
        }
        throw Exception('Image upload failed: ${response.error}');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error uploading image: $e');
        print('File path: $filePath');
        print('Filename: $filename');
      }
      rethrow; // Re-throw to handle the exception further up the chain
    }
  }
}
