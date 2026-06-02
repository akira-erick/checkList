class ChecklistItem {
  final int? id;
  final String title;
  final String description;
  final DateTime? checkedAt;

  ChecklistItem({
    this.id,
    required this.title,
    required this.description,
    this.checkedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'checkedAt': checkedAt?.toIso8601String(),
    };
  }

  static ChecklistItem fromMap(Map<String, dynamic> map) {
    return ChecklistItem(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      checkedAt:
          map['checkedAt'] != null ? DateTime.parse(map['checkedAt']) : null,
    );
  }

  bool get isChecked => checkedAt != null;

  ChecklistItem toggle() {
    return ChecklistItem(
      id: id,
      title: title,
      description: description,
      checkedAt: isChecked ? null : DateTime.now(),
    );
  }
}
