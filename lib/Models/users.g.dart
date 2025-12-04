// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'users.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Users _$UsersFromJson(Map<String, dynamic> json) => Users(
  id: json['id'] as String?,
  name: json['name'] as String?,
  profile_url: json['profile_url'] as String?,
  password: json['password'] as String?,
  username: json['username'] as String?,
  email: json['email'] as String?,
  mobile_number: json['mobile_number'] as String?,
  dateJoined: json['dateJoined'] as String?,
  first_name: json['first_name'] as String?,
  groups: json['groups'] as String?,
  is_active: json['is_active'] as String?,
  is_staff: json['is_staff'] as String?,
  is_superuser: json['is_superuser'] as String?,
  last_login: json['last_login'] as String?,
  last_name: json['last_name'] as String?,
  userPermissions: json['userPermissions'] as String?,
);

Map<String, dynamic> _$UsersToJson(Users instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'profile_url': instance.profile_url,
  'password': instance.password,
  'username': instance.username,
  'email': instance.email,
  'mobile_number': instance.mobile_number,
  'dateJoined': instance.dateJoined,
  'first_name': instance.first_name,
  'groups': instance.groups,
  'is_active': instance.is_active,
  'is_staff': instance.is_staff,
  'is_superuser': instance.is_superuser,
  'last_login': instance.last_login,
  'last_name': instance.last_name,
  'userPermissions': instance.userPermissions,
};
