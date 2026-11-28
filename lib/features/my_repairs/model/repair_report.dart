import 'package:cloud_firestore/cloud_firestore.dart';

class RepairReport {
  final String id;
  final String diagnosisTitle;
  final String diagnosisSubtitle;
  final String aiSuggestion;
  final int confidence;
  final List<String> howToFix;
  final String manualMarkdown;
  final String youtubeVideoUrl;
  final String? imagePath;
  final DateTime createdAt;

  const RepairReport({
    required this.id,
    required this.diagnosisTitle,
    required this.diagnosisSubtitle,
    required this.aiSuggestion,
    required this.confidence,
    required this.howToFix,
    required this.manualMarkdown,
    required this.youtubeVideoUrl,
    this.imagePath,
    required this.createdAt,
  });

  factory RepairReport.fromMap(String id, Map<String, dynamic> map) {
    return RepairReport(
      id: id,
      diagnosisTitle: map['diagnosisTitle'] ?? '',
      diagnosisSubtitle: map['diagnosisSubtitle'] ?? '',
      aiSuggestion: map['aiSuggestion'] ?? '',
      confidence: (map['confidence'] as num?)?.toInt() ?? 0,
      howToFix: List<String>.from(map['howToFix'] ?? []),
      manualMarkdown: map['manualMarkdown'] ?? '',
      youtubeVideoUrl: map['youtubeVideoUrl'] ?? '',
      imagePath: map['imagePath'],
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'diagnosisTitle': diagnosisTitle,
      'diagnosisSubtitle': diagnosisSubtitle,
      'aiSuggestion': aiSuggestion,
      'confidence': confidence,
      'howToFix': howToFix,
      'manualMarkdown': manualMarkdown,
      'youtubeVideoUrl': youtubeVideoUrl,
      'imagePath': imagePath,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}
