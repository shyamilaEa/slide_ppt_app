class PptRequest {
  final String topic;
  final String email;
  final String accessId;
  final String template;

  PptRequest({
    required this.topic,
    required this.email,
    required this.accessId,
    required this.template,
  });

  Map<String, dynamic> toJson() {
    return {
      "topic": topic,
      "email": email,
      "accessId": accessId,
      "template": template,
    };
  }
}
