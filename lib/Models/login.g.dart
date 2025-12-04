// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Login _$LoginFromJson(Map<String, dynamic> json) => Login(
  user: User.fromJson(json['user'] as Map<String, dynamic>),
  tokens: Tokens.fromJson(json['tokens'] as Map<String, dynamic>),
);

Map<String, dynamic> _$LoginToJson(Login instance) => <String, dynamic>{
  'user': instance.user,
  'tokens': instance.tokens,
};

Tokens _$TokensFromJson(Map<String, dynamic> json) => Tokens(
  refresh: json['refresh'] as String,
  access: json['access'] as String,
);

Map<String, dynamic> _$TokensToJson(Tokens instance) => <String, dynamic>{
  'refresh': instance.refresh,
  'access': instance.access,
};

User _$UserFromJson(Map<String, dynamic> json) => User(
  id: json['id'] as String,
  email: json['email'] as String,
  password: json['password'] as String,
  username: json['username'] as String,
);

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'password': instance.password,
  'username': instance.username,
};

LoginRequest _$LoginRequestFromJson(Map<String, dynamic> json) => LoginRequest(
  email: json['email'] as String,
  password: json['password'] as String,
);

Map<String, dynamic> _$LoginRequestToJson(LoginRequest instance) =>
    <String, dynamic>{'email': instance.email, 'password': instance.password};
