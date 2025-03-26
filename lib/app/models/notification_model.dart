class NotificationModel {
  int id;
  int type;
  String title;
  String content;
  int? priority;
  String? image;
  Map<String, dynamic> metadata; // Ensuring it's always a valid Map
  bool isRead;
  String? readAt;
  String createdAt;

  NotificationModel({
    required this.id,
    required this.type,
    required this.title,
    required this.content,
    this.priority,
    this.metadata = const {}, // Default empty map to prevent null issues
    required this.isRead,
    this.readAt,
    required this.createdAt,
  });

  // Factory constructor for creating an instance from JSON
  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'],
      type: json['type'],
      title: json['title'],
      content: json['content'],
      priority: json['priority'],
      metadata: json['meteadata'] as Map<String, dynamic>? ?? {}, // Ensuring safe conversion
      isRead: json['is_read'] ?? false,
      readAt: json['read_at'],
      createdAt: json['created_at'],
    );
  }

  // Converts the instance to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'title': title,
      'content': content,
      'priority': priority,
      'metadata': metadata, // Ensure metadata is included properly
      'is_read': isRead,
      'read_at': readAt,
      'created_at': createdAt,
    };
  }
}
