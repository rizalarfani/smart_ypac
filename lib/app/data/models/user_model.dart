class User {
  final int? id;
  final String? nis;
  final String? fullName;
  final String? className;
  final String? ketunaan;
  final String? email;
  final String? phone;
  final String? placeBirth;
  final String? dateBirth;
  final String? address;
  final String? schoolLevel;
  final String? photoProfileUrl;

  User({
    this.id,
    this.nis,
    this.fullName,
    this.className,
    this.ketunaan,
    this.email,
    this.phone,
    this.placeBirth,
    this.dateBirth,
    this.address,
    this.schoolLevel,
    this.photoProfileUrl,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      nis: json['nis'],
      fullName: json['full_name']?.toString(),
      className: json['class'],
      ketunaan: json['ketunaan'],
      email: json['email'],
      phone: json['phone'],
      placeBirth: json['place_birth'],
      dateBirth: json['date_birth'],
      address: json['address'] ?? '',
      schoolLevel: json['school_level'],
      photoProfileUrl: json['photo_profile_url'],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['nis'] = nis;
    data['full_name'] = fullName;
    data['class'] = className;
    data['email'] = email;
    data['place_birth'] = placeBirth;
    data['date_birth'] = dateBirth;
    data['address'] = address;
    data['school_level'] = schoolLevel;
    data['photo_profile_url'] = photoProfileUrl;
    return data;
  }
}
