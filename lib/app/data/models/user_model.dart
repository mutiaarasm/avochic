class UserModel {
  final int? id;
  final String? name;
  final String? email;
  final String? token;

  UserModel({
    this.id,
    this.name,
    this.email,
    this.token,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? json['user']?['id'],
      name: json['name'] ?? json['user']?['name'],
      email: json['email'] ?? json['user']?['email'],
      token: json['token'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'token': token,
    };
  }
}
