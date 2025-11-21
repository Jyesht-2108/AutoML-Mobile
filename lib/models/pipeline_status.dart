class PipelineStage {
  final String name;
  final String status;
  final String message;
  final String timestamp;

  PipelineStage({
    required this.name,
    required this.status,
    required this.message,
    required this.timestamp,
  });

  factory PipelineStage.fromJson(Map<String, dynamic> json) {
    return PipelineStage(
      name: json['stage'] ?? '',
      status: json['status'] ?? '',
      message: json['message'] ?? '',
      timestamp: json['timestamp'] ?? '',
    );
  }
}
