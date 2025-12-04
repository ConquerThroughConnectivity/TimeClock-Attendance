

import 'package:json_annotation/json_annotation.dart';


part 'users.g.dart';

@JsonSerializable()
class Users {
    String? id;
    String? name;
    String? profile_url;
    String? password;
    String? username;
    String? email;
    String? mobile_number;
    String? dateJoined;
    String? first_name;
    String? groups;
    String? is_active;
    String? is_staff;
    String? is_superuser;
    String? last_login;
    String? last_name;
    String? userPermissions;

    Users({
        required this.id,
        required this.name,
        required this.profile_url,
        required this.password,
        required this.username,
        required this.email,
        required this.mobile_number,
        required this.dateJoined,
        required this.first_name,
        required this.groups,
        required this.is_active,
        required this.is_staff,
        required this.is_superuser,
        required this.last_login,
        required this.last_name,
        required this.userPermissions,
    });

   factory Users.fromJson(Map<String, dynamic> json) => _$UsersFromJson(json);
}
