class DocumentModel {
  final int? id;
  final String? name;
  final String? url;
  final String? path;
  final String? uploadedAt;

  DocumentModel({
    this.id,
    this.name,
    this.url,
    this.path,
    this.uploadedAt,
  });

  // Copy with method
  DocumentModel copyWith({
    int? id,
    String? name,
    String? url,
    String? path,
    String? uploadedAt,
  }) {
    return DocumentModel(
      id: id ?? this.id,
      name: name ?? this.name,
      url: url ?? this.url,
      path: path ?? this.path,
      uploadedAt: uploadedAt ?? this.uploadedAt,
    );
  }

  // toJson method
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'url': url,
      'uploaded_at': uploadedAt,
    };
  }

  // Factory method to create instance from JSON
  factory DocumentModel.fromJson(Map<String, dynamic> json) {
    return DocumentModel(
      id: json['id'] as int?,
      name: json['name'] as String?,
      url: json['url'] as String?,
      uploadedAt: json['uploaded_at'] as String?,
    );
  }

  @override
  String toString() {
    return 'DocumentModel(id: $id, name: $name, url: $url, uploadedAt: $uploadedAt)';
  }
}
