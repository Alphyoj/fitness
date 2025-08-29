class UserProfile {
  int? id;
  String name;
  int age;
  double weight;
  double height;

  UserProfile({
    this.id,
    required this.name,
    required this.age,
    required this.weight,
    required this.height,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id ?? 1,
      'name': name,
      'age': age,
      'weight': weight,
      'height': height,
    };
  }

  factory UserProfile.fromMap(Map<String, dynamic> m) {
    return UserProfile(
      id: m['id'] as int?,
      name: m['name'] as String,
      age: m['age'] as int,
      weight: (m['weight'] as num).toDouble(),
      height: (m['height'] as num).toDouble(),
    );
  }
}
