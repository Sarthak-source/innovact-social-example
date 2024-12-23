import 'package:inovact/features/add_post/data/data_sources/add_post_api_service.dart';
import 'package:inovact/features/add_post/domain/repository_interfaces/add_post_repository.dart';

class AddPostRepositoryImpl implements AddPostRepository {
  final AddPostApiService apiService;

  AddPostRepositoryImpl(this.apiService);

  @override
  Future<Map<String, dynamic>> createPost(Map<String, dynamic> content) async {
    try {
      return await apiService.createPost(content);
    } catch (e) {
      throw Exception('Failed to create post: $e');
    }
  }

  @override
  Future<Map<String, dynamic>> createTeamPost(
      Map<String, dynamic> content) async {
    try {
      return await apiService.createTeamPost(content);
    } catch (e) {
      throw Exception('Failed to create team post: $e');
    }
  }

  @override
  Future<Map<String, dynamic>> createThought(
      Map<String, dynamic> content) async {
    try {
      return await apiService.createThought(content);
    } catch (e) {
      throw Exception('Failed to create thought: $e');
    }
  }
}
