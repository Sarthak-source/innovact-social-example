import 'package:cloudinary/cloudinary.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class CloudinaryService {
  late final Cloudinary _cloudinary;

  CloudinaryService() {
     // Load environment variables
    _cloudinary = Cloudinary.signedConfig(
      apiKey: dotenv.env['CLOUDINARY_API_KEY']!,
      apiSecret: dotenv.env['CLOUDINARY_API_SECRET']!,
      cloudName: dotenv.env['CLOUDINARY_CLOUD_NAME']!,
    );
  }

  Future<CloudinaryResponse> uploadImage({
    required String filePath,
    //required String folder,
    String fileName = '',
  }) async {
    final response = await _cloudinary.upload(
      file: filePath,
      //folder: folder,
      fileName: fileName,
      resourceType: CloudinaryResourceType.image,
    );

    return response;
  }

  Future<CloudinaryResponse> deleteImage(String publicId) async {
    final response = await _cloudinary.destroy(
      publicId,
      resourceType: CloudinaryResourceType.image,
    );

    return response;
  }
}
