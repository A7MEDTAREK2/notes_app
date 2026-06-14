import 'package:cloud_firestore/cloud_firestore.dart';

class NoteModel {
  String headline;
  String description;
  DateTime createAt;
  final String uName;
  String? userId;
  String? imageUrl;
  String? noteId;

  NoteModel({
    required this.headline,
    required this.description,
    required this.createAt,
    required this.uName,
    this.userId,
    this.imageUrl,
    this.noteId,
  });

  factory NoteModel.fromJson(Map<String, dynamic> json) {
    return NoteModel(
      headline: json['headline'] ?? '',
      description: json['description'] ?? '',
      createAt: json['createAt'] is Timestamp
          ? (json['createAt'] as Timestamp).toDate()
          : DateTime.parse(json['createAt']),
      uName: json['uName'] ?? '',
      userId: json['userId'],
      noteId: json['noteId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'headline': headline,
      'description': description,
      'createAt': Timestamp.fromDate(createAt),
      'uName': uName,
    };
  }
}