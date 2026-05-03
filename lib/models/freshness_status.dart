class FreshnessStatus {
  final String status;
  final double confidence;

  FreshnessStatus({
    required this.status,
    required this.confidence,
  });

  factory FreshnessStatus.fromJson(Map<String, dynamic> json) {
    return FreshnessStatus(
      status: json['status'] ?? 'Unknown',
      confidence: (json['confidence'] ?? 0).toDouble(),
    );
  }
}