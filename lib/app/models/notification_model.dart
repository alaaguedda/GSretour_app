import 'dart:ffi';

class NotificationModel {
  int? id;
  String? title;
  String? content;
  bool? isRead;
  int? companyId;
  String? readAt;
  String? createdAt;
  String? imagePath;
  int? maxperstar;
  NotificationModel({
    this.id,
    this.content,
    this.isRead,
    this.readAt,
    this.createdAt,
    this.imagePath,
  });

  NotificationModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    content = json['content'];
    isRead = json['is_read'];
    readAt = json['read_at'];
    createdAt = json['created_at'];
    companyId = json['company_id'];
    maxperstar = json['max_per_star'];
    imagePath = json['image'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['content'] = content;
    data['is_read'] = isRead;
    data['read_at'] = readAt;
    data['created_at'] = createdAt;
    data['max_per_star'] = maxperstar;
    data['image'] = imagePath;
    return data;
  }
}

