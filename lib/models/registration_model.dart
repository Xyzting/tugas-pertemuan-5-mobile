class RegistrationModel {
  String name;
  String email;
  String password;
  String confirmPassword;
  String gender;
  List<String> hobbies;
  String city;

  RegistrationModel({
    this.name = '',
    this.email = '',
    this.password = '',
    this.confirmPassword = '',
    this.gender = '',
    this.hobbies = const [],
    this.city = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'gender': gender,
      'hobbies': hobbies.join(', '),
      'city': city,
    };
  }
}
