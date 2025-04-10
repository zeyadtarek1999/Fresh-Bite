import 'package:freshBakes/features/profile/domain/entities/profile_entity.dart';

class ProfileModel extends ProfileEntity {
  ProfileModel({
    required int id,
    required String name,
    required String email,
    required String phone,
  }) : super(
    id: id,
    name: name,
    email: email,
    phone: phone,
  );

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    // Null check to ensure 'user' exists in the response
    if (json['data'] != null && json['data']['user'] != null) {
      return ProfileModel(
        id: json['data']['user']['id'] ?? 0, // Default to 0 if null
        name: json['data']['user']['name'] ?? '',
        email: json['data']['user']['email'] ?? '',
        phone: json['data']['user']['phone'] ?? '',
      );
    } else {
      throw Exception("User data is missing or malformed in the response");
    }
  }

  ProfileEntity toEntity() {
    return ProfileEntity(
      id: id,
      name: name,
      email: email,
      phone: phone,
    );
  }
}
