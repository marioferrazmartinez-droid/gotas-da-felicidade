class Message {
  final String id;
  final String title;
  final String text;
  final String footer;
  bool isFavorite;

  Message({
    required this.id,
    required this.title,
    required this.text,
    required this.footer,
    this.isFavorite = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'text': text,
      'footer': footer,
      'isFavorite': isFavorite,
    };
  }

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      text: json['text'] ?? '',
      footer: json['footer'] ?? '',
      isFavorite: json['isFavorite'] ?? false,
    );
  }
}
