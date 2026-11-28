class DiagnosisResult {
  final String diagnosisTitle;
  final String diagnosisSubtitle;
  final String aiSuggestion;
  final int confidence;
  final List<String> howToFix;
  final String manualMarkdown;
  final String youtubeVideoUrl;

  const DiagnosisResult({
    required this.diagnosisTitle,
    required this.diagnosisSubtitle,
    required this.aiSuggestion,
    required this.confidence,
    required this.howToFix,
    required this.manualMarkdown,
    required this.youtubeVideoUrl,
  });

  factory DiagnosisResult.fromJson(Map<String, dynamic> json) {
    return DiagnosisResult(
      diagnosisTitle: json['diagnosisTitle'] as String? ?? '',
      diagnosisSubtitle: json['diagnosisSubtitle'] as String? ?? '',
      aiSuggestion: json['aiSuggestion'] as String? ?? '',
      confidence: ((json['confidence'] as num?) ?? 0).toInt().clamp(0, 100),
      howToFix: (json['howToFix'] as List<dynamic>? ?? [])
          .map((step) => step.toString())
          .toList(),
      manualMarkdown: json['manualMarkdown'] as String? ?? '',
      youtubeVideoUrl: json['youtubeVideoUrl'] as String? ?? '',
    );
  }
}
