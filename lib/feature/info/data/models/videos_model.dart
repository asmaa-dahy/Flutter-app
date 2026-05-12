import 'package:cloud_firestore/cloud_firestore.dart';

class VideoModel {
  final String id;
  final String title;
  final String videoUrl;
  final String thumbnail;
  final String duration;

  VideoModel({
    required this.id,
    required this.title,
    required this.videoUrl,
    required this.thumbnail,
    required this.duration, 
  });

  factory VideoModel.fromJson(Map<String, dynamic> json, String id) {
    return VideoModel(
      id: id,
      title: json['title'] ?? '',
      videoUrl: json['url'] ?? '',
      thumbnail: json['thumbnail'] ?? '',
      duration: json['duration'] ?? '',

  
    );
  }
}
