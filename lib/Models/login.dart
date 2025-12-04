
import 'package:json_annotation/json_annotation.dart';
part 'login.g.dart';

@JsonSerializable()
class Login {
    User user;
    Tokens tokens;

    Login({ 
        required this.user,
        required this.tokens,
    });

    
  factory Login.fromJson(Map<String, dynamic> json) => _$LoginFromJson(json);
  Map<String, dynamic> toJson() => _$LoginToJson(this);
}

@JsonSerializable()
class Tokens {
    String refresh;
    String access;
    Tokens({
        required this.refresh,
        required this.access,
    });
    factory Tokens.fromJson(Map<String, dynamic> json) => _$TokensFromJson(json);
    Map<String, dynamic> toJson() => _$TokensToJson(this);
}


@JsonSerializable()
class User {
    String id;
    String email;
    String password;
    String username;

    User({
        required this.id,
        required this.email,
        required this.password,
        required this.username,
    });

   factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
   Map<String, dynamic> toJson() => _$UserToJson(this);
}

@JsonSerializable()
class LoginRequest{
  String email;
  String password;

  LoginRequest({required this.email, required this.password});


   factory LoginRequest.fromJson(Map<String, dynamic> json) => _$LoginRequestFromJson(json);
   Map<String, dynamic> toJson() => _$LoginRequestToJson(this);

  
}
