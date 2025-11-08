class ContactModel {
  String username;
  String phone;

  ContactModel({required this.username, required this.phone});

  Map<String, dynamic> toJson() => {
        'username': username,
        'phone': phone,
      };

  factory ContactModel.fromJson(Map<String, dynamic> json) => ContactModel(
        username: json['username'],
        phone: json['phone'],
      );
}
