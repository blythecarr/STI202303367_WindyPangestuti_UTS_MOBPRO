class JournalEntry {
  final String title;
  final String content;
  final DateTime date;
  final String? imageBase64;

  JournalEntry({
    required this.title,
    required this.content,
    required this.date,
    this.imageBase64,
  });

  Map<String, dynamic> toJson() => {
        'title': title,
        'content': content,
        'date': date.toIso8601String(),
        'imageBase64': imageBase64,
      };

  factory JournalEntry.fromJson(Map<String, dynamic> json) => JournalEntry(
        title: json['title'] ?? '',
        content: json['content'] ?? '',
        date: DateTime.parse(json['date']),
        imageBase64: json['imageBase64'],
      );
}
