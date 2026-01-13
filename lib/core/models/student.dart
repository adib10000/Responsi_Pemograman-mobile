class Student {
  final int? id;
  final String nim;
  final String name;

  Student({
    this.id,
    required this.nim,
    required this.name,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nim': nim,
      'name': name,
    };
  }

  factory Student.fromMap(Map<String, dynamic> map) {
    return Student(
      id: map['id'],
      nim: map['nim'],
      name: map['name'],
    );
  }

  Student copyWith({
    int? id,
    String? nim,
    String? name,
  }) {
    return Student(
      id: id ?? this.id,
      nim: nim ?? this.nim,
      name: name ?? this.name,
    );
  }
}
