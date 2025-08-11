import 'dart:convert';

NotificationData notificationDataFromJson(String str) =>
    NotificationData.fromJson(json.decode(str));

String notificationDataToJson(NotificationData data) =>
    json.encode(data.toJson());

class NotificationData {
  NotificationData({
    this.id,
    this.type,
    this.body,
    this.title,
    this.courseId,
    this.lessonId,
  });

  dynamic id;
  String? type;
  String? title;
  String? body;
  dynamic courseId;
  dynamic lessonId;

  factory NotificationData.fromJson(Map<String, dynamic> json) =>
      NotificationData(
        id: json["id"] == null ? null : json["id"].toString().trim(),
        type: json["type"] == null ? null : json["type"].toString().trim(),
        title: json["title"] == null ? null : json["title"].toString().trim(),
        body: json["body"] == null ? null : json["body"].toString().trim(),
        courseId: json["course_id"] == null
            ? null
            : json["course_id"].toString().trim(),
        lessonId: json["lesson_content_id"] == null
            ? null
            : json["lesson_content_id"].toString().trim(),
      );

  Map<String, dynamic> toJson() => {
        "id": id == null ? null : id,
        "type": type == null ? null : type,
        "body": body == null ? null : body,
        "title": title == null ? null : title,
        "course_id": courseId == null ? null : courseId,
        "lesson_content_id": lessonId == null ? null : lessonId,
      };
}
