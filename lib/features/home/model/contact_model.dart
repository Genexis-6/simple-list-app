class ContactModel {
  String username;
  String phone;
  String? profilePath; // optional file path to profile image

  ContactModel({
    required this.username,
    required this.phone,
    this.profilePath,
  });

  // Convert to JSON
  Map<String, dynamic> toJson() => {
        'username': username,
        'phone': phone,
        'profilePath': profilePath,
      };

  // Create from JSON
  factory ContactModel.fromJson(Map<String, dynamic> json) => ContactModel(
        username: json['username'],
        phone: json['phone'],
        profilePath: json['profilePath'],
      );
}
