import 'package:json_annotation/json_annotation.dart';
part 'timeclock.g.dart';

@JsonSerializable()
class UserClockInOut {
    List<Datum> data;

    UserClockInOut({
        required this.data,
    });

    factory UserClockInOut.fromJson(Map<String, dynamic> json) => _$UserClockInOutFromJson(json);
    Map<String, dynamic> toJson() => _$UserClockInOutToJson(this);
   
   
}


@JsonSerializable()
class Datum {
    String id;
    String userID;
    String time_in;
    String time_out;
    String time_in_description;
    String time_out_description;
    String time_out_location;
    String time_in_location;
    DateTime date;
    String hrs;

    Datum({
        required this.id,
        required this.userID,
        required this.time_in,
        required this.time_out,
        required this.time_in_description,
        required this.time_out_description,
        required this.time_out_location,
        required this.time_in_location,
        required this.date,
        required this.hrs,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => _$DatumFromJson(json);
    Map<String, dynamic> toJson() => _$DatumToJson(this);
   
}

@JsonSerializable()
class TimeIn {
    String userID;
    String time_in;
    String time_in_description;
    String time_in_location;
    String date;


    TimeIn({
        required this.userID,
        required this.time_in,
        required this.time_in_description,
        required this.time_in_location,
        required this.date,
  
    });


    factory TimeIn.fromJson(Map<String, dynamic> json) => _$TimeInFromJson(json);
    Map<String, dynamic> toJson() => _$TimeInToJson(this);
   
}
@JsonSerializable()
class TimeOut {
    String time_out;
    String time_out_description;
    String time_out_location;
    String date;
    TimeOut({
        required this.time_out,
        required this.time_out_description,
        required this.time_out_location,
        required this.date,

    });
    factory TimeOut.fromJson(Map<String, dynamic> json) => _$TimeOutFromJson(json);
    Map<String, dynamic> toJson() => _$TimeOutToJson(this);
   
}
@JsonSerializable()
class ProfileOverView {
  @JsonKey(name: "user_data")
  final List<UserData>? userData;

  @JsonKey(name: "timeclock_data")
  final List<TimeclockData>? timeclockData;
    ProfileOverView({
        required this.userData,
        required this.timeclockData,
    });

    factory ProfileOverView.fromJson(Map<String, dynamic> json) => _$ProfileOverViewFromJson(json);
    Map<String, dynamic> toJson() => _$ProfileOverViewToJson(this);
}

@JsonSerializable()
class TimeclockData {
    String? id;
    String? userId;
    // ignore: non_constant_identifier_names
    String? time_in;
    // ignore: non_constant_identifier_names
    String? time_out;
    // ignore: non_constant_identifier_names
    String? time_in_description;
    // ignore: non_constant_identifier_names
    String? time_out_description;
    // ignore: non_constant_identifier_names
    String? time_out_location;
    // ignore: non_constant_identifier_names
    String? time_in_location;
    DateTime? date;
    String? hrs;

    TimeclockData({
        required this.id,
        required this.userId,
        // ignore: non_constant_identifier_names
        required this.time_in,
        // ignore: non_constant_identifier_names
        required this.time_out,
        // ignore: non_constant_identifier_names
        required this.time_in_description,
        // ignore: non_constant_identifier_names
        required this.time_out_description,
        // ignore: non_constant_identifier_names
        required this.time_out_location,
        // ignore: non_constant_identifier_names
        required this.time_in_location,
        required this.date,
        required this.hrs,
    });

    factory TimeclockData.fromJson(Map<String, dynamic> json) => _$TimeclockDataFromJson(json);
    Map<String, dynamic> toJson() => _$TimeclockDataToJson(this);
}

@JsonSerializable()
class UserData {
    String? id;
    String? name;
    String? profile_url;
    String? password;
    String? username;
    String? email;
    String? mobile_number;
    String? date_joined;
    String? first_name;
    String? groups;
    String? is_active;
    String? is_staff;
    String? is_superuser;
    String? last_login;
    String? last_name;
    String? user_permissions;
    String? bio;
    String? job_title;


    UserData({
        required this.id,
        required this.name,
        required this.profile_url,
        required this.password,
        required this.username,
        required this.email,
        required this.mobile_number,
        required this.date_joined,
        required this.first_name,
        required this.groups,
        required this.is_active,
        required this.is_staff,
        required this.is_superuser,
        required this.last_login,
        required this.last_name,
        required this.user_permissions,
        required this.bio,
        required this.job_title,
    });

 
    factory UserData.fromJson(Map<String, dynamic> json) => _$UserDataFromJson(json);
    Map<String, dynamic> toJson() => _$UserDataToJson(this);
}


@JsonSerializable()
class ErrorToken {
    String detail;
    String code;
    List<Message> messages;

    ErrorToken({
        required this.detail,
        required this.code,
        required this.messages,
    });

    factory ErrorToken.fromJson(Map<String, dynamic> json) => _$ErrorTokenFromJson(json);
    Map<String, dynamic> toJson() => _$ErrorTokenToJson(this);
}


@JsonSerializable()
class Message {
    String tokenClass;
    String tokenType;
    String message;

    Message({
        required this.tokenClass,
        required this.tokenType,
        required this.message,
    });

    factory Message.fromJson(Map<String, dynamic> json) => _$MessageFromJson(json);
    Map<String, dynamic> toJson() => _$MessageToJson(this);
}




@JsonSerializable()
class Error {
    String error;

    Error({
        required this.error,
    });

   factory Error.fromJson(Map<String, dynamic> json) => _$ErrorFromJson(json);
    Map<String, dynamic> toJson() => _$ErrorToJson(this);
}


@JsonSerializable()
class ChatConvo {
    String id;
    String fromuserid;
    String userid;
    String photo;
    String name;
    List<String> message;
    String date_send;

    ChatConvo({
        required this.id,
        required this.fromuserid,
        required this.userid,
        required this.photo,
        required this.name,
        required this.message,
        required this.date_send,
    });


   factory ChatConvo.fromJson(Map<String, dynamic> json) => _$ChatConvoFromJson(json);
    Map<String, dynamic> toJson() => _$ChatConvoToJson(this);

  
}



@JsonSerializable()
class Conversation {
    Profile profile;
    Chat chat;

    Conversation({
        required this.profile,
        required this.chat,
    });
  
   factory Conversation.fromJson(Map<String, dynamic> json) => _$ConversationFromJson(json);
    Map<String, dynamic> toJson() => _$ConversationToJson(this);
  
}

class Users {
    Chat chat;

    Users({
        required this.chat,
    });

    factory Users.fromJson(Map<String, dynamic> json) => Users(
        chat: Chat.fromJson(json["Chat"]),
    );

    Map<String, dynamic> toJson() => {
        "Chat": chat.toJson(),
    };
}
@JsonSerializable()
class Chat {
    ChatMate user;
    ChatMate chatMate;

    Chat({
        required this.user,
        required this.chatMate,
    });

   factory Chat.fromJson(Map<String, dynamic> json) => _$ChatFromJson(json);
    Map<String, dynamic> toJson() => _$ChatToJson(this);
}

@JsonSerializable()
class ChatMate {
    String id;
    String fromuserid;
    String touserid;
    String usermessage;
    bool isUser;
    DateTime dateSend;

    ChatMate({
        required this.id,
        required this.fromuserid,
        required this.touserid,
        required this.usermessage,
        required this.isUser,
        required this.dateSend,
    });

   
   factory ChatMate.fromJson(Map<String, dynamic> json) => _$ChatMateFromJson(json);
    Map<String, dynamic> toJson() => _$ChatMateToJson(this);
}

class Profile {
    String id;
    String fromuserid;
    String userid;
    String photo;
    String name;
    List<String> message;
    DateTime dateSend;

    Profile({
        required this.id,
        required this.fromuserid,
        required this.userid,
        required this.photo,
        required this.name,
        required this.message,
        required this.dateSend,
    });

    factory Profile.fromJson(Map<String, dynamic> json) => Profile(
        id: json["id"],
        fromuserid: json["fromuserid"],
        userid: json["userid"],
        photo: json["photo"],
        name: json["name"],
        message: List<String>.from(json["message"].map((x) => x)),
        dateSend: DateTime.parse(json["date_send"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "fromuserid": fromuserid,
        "userid": userid,
        "photo": photo,
        "name": name,
        "message": List<dynamic>.from(message.map((x) => x)),
        "date_send": "${dateSend.year.toString().padLeft(4, '0')}-${dateSend.month.toString().padLeft(2, '0')}-${dateSend.day.toString().padLeft(2, '0')}",
    };
}


@JsonSerializable()
class SendMessage{
  String fromuserid;
  String touserid;
  String usermessage;
  String date_send;

  SendMessage({
    required this.fromuserid,
    required this.touserid,
    required this.usermessage,
    required this.date_send
  });

   factory SendMessage.fromJson(Map<String, dynamic> json) => _$SendMessageFromJson(json);
    Map<String, dynamic> toJson() => _$SendMessageToJson(this);
}

@JsonSerializable() 
class ConversationUsersData{
    Chat chat;
    ConversationUsersData({
        required this.chat,
    });

    factory ConversationUsersData.fromJson(Map<String, dynamic> json) => _$ConversationUsersDataFromJson(json);
    Map<String, dynamic> toJson() => _$ConversationUsersDataToJson(this);
}
























