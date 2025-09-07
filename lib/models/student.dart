class Student {
  final String id;
  final String name;
  final int age;
  final String gender;
  final String grade;

  Student({
    required this.id,
    required this.name,
    required this.age,
    required this.gender,
    required this.grade,
  });

  // Convert Student object to JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'gender': gender,
      'grade': grade,
    };
  }

  // Create Student object from JSON map — FIXED NAME
  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'] as String,
      name: json['name'] as String,
      age: json['age'] as int,
      gender: json['gender'] as String,
      grade: json['grade'] as String,
    );
  }

  // Create a copy with optional field overrides — great for updates!
  Student copyWith({
    String? id,
    String? name,
    int? age,
    String? gender,
    String? grade,
  }) {
    return Student(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      grade: grade ?? this.grade,
    );
  }

  @override
  String toString() {
    return 'Student{id: $id, name: $name, age: $age, gender: $gender, grade: $grade}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Student && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
