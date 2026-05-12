class SignUpModel {
  final String id;
  final String name;
  final String email;


  SignUpModel({
    required this.id,
    required this.name,
    required this.email,

  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
 
    };
  }

  factory SignUpModel.fromMap(Map<String, dynamic> map) {
    return SignUpModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
   
    );
  }
}
