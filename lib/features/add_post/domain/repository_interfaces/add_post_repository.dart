abstract class AddPostRepository {
  Future<Map<String, dynamic>> createPost(Map<String, dynamic> content);
  Future<Map<String, dynamic>> createTeamPost(Map<String, dynamic> content);
  Future<Map<String, dynamic>> createThought(Map<String, dynamic> content);
}
