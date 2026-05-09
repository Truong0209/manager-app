class UserModel {
  String id;
  String name;
  String email;
  int age;

  UserModel({required this.id, required this.name, required this.email, required this.age});

  Map<String, dynamic> toMap() => {
    "name": name,
    "email": email,
    "age": age,
  };
}