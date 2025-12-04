// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timeclock.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserClockInOut _$UserClockInOutFromJson(Map<String, dynamic> json) =>
    UserClockInOut(
      data:
          (json['data'] as List<dynamic>)
              .map((e) => Datum.fromJson(e as Map<String, dynamic>))
              .toList(),
    );

Map<String, dynamic> _$UserClockInOutToJson(UserClockInOut instance) =>
    <String, dynamic>{'data': instance.data};

Datum _$DatumFromJson(Map<String, dynamic> json) => Datum(
  id: json['id'] as String,
  userID: json['userID'] as String,
  time_in: json['time_in'] as String,
  time_out: json['time_out'] as String,
  time_in_description: json['time_in_description'] as String,
  time_out_description: json['time_out_description'] as String,
  time_out_location: json['time_out_location'] as String,
  time_in_location: json['time_in_location'] as String,
  date: DateTime.parse(json['date'] as String),
  hrs: json['hrs'] as String,
);

Map<String, dynamic> _$DatumToJson(Datum instance) => <String, dynamic>{
  'id': instance.id,
  'userID': instance.userID,
  'time_in': instance.time_in,
  'time_out': instance.time_out,
  'time_in_description': instance.time_in_description,
  'time_out_description': instance.time_out_description,
  'time_out_location': instance.time_out_location,
  'time_in_location': instance.time_in_location,
  'date': instance.date.toIso8601String(),
  'hrs': instance.hrs,
};

TimeIn _$TimeInFromJson(Map<String, dynamic> json) => TimeIn(
  userID: json['userID'] as String,
  time_in: json['time_in'] as String,
  time_in_description: json['time_in_description'] as String,
  time_in_location: json['time_in_location'] as String,
  date: json['date'] as String,
);

Map<String, dynamic> _$TimeInToJson(TimeIn instance) => <String, dynamic>{
  'userID': instance.userID,
  'time_in': instance.time_in,
  'time_in_description': instance.time_in_description,
  'time_in_location': instance.time_in_location,
  'date': instance.date,
};

TimeOut _$TimeOutFromJson(Map<String, dynamic> json) => TimeOut(
  time_out: json['time_out'] as String,
  time_out_description: json['time_out_description'] as String,
  time_out_location: json['time_out_location'] as String,
  date: json['date'] as String,
);

Map<String, dynamic> _$TimeOutToJson(TimeOut instance) => <String, dynamic>{
  'time_out': instance.time_out,
  'time_out_description': instance.time_out_description,
  'time_out_location': instance.time_out_location,
  'date': instance.date,
};

ProfileOverView _$ProfileOverViewFromJson(Map<String, dynamic> json) =>
    ProfileOverView(
      userData:
          (json['user_data'] as List<dynamic>?)
              ?.map((e) => UserData.fromJson(e as Map<String, dynamic>))
              .toList(),
      timeclockData:
          (json['timeclock_data'] as List<dynamic>?)
              ?.map((e) => TimeclockData.fromJson(e as Map<String, dynamic>))
              .toList(),
    );

Map<String, dynamic> _$ProfileOverViewToJson(ProfileOverView instance) =>
    <String, dynamic>{
      'user_data': instance.userData,
      'timeclock_data': instance.timeclockData,
    };

TimeclockData _$TimeclockDataFromJson(Map<String, dynamic> json) =>
    TimeclockData(
      id: json['id'] as String?,
      userId: json['userId'] as String?,
      time_in: json['time_in'] as String?,
      time_out: json['time_out'] as String?,
      time_in_description: json['time_in_description'] as String?,
      time_out_description: json['time_out_description'] as String?,
      time_out_location: json['time_out_location'] as String?,
      time_in_location: json['time_in_location'] as String?,
      date:
          json['date'] == null ? null : DateTime.parse(json['date'] as String),
      hrs: json['hrs'] as String?,
    );

Map<String, dynamic> _$TimeclockDataToJson(TimeclockData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'time_in': instance.time_in,
      'time_out': instance.time_out,
      'time_in_description': instance.time_in_description,
      'time_out_description': instance.time_out_description,
      'time_out_location': instance.time_out_location,
      'time_in_location': instance.time_in_location,
      'date': instance.date?.toIso8601String(),
      'hrs': instance.hrs,
    };

UserData _$UserDataFromJson(Map<String, dynamic> json) => UserData(
  id: json['id'] as String?,
  name: json['name'] as String?,
  profile_url: json['profile_url'] as String?,
  password: json['password'] as String?,
  username: json['username'] as String?,
  email: json['email'] as String?,
  mobile_number: json['mobile_number'] as String?,
  date_joined: json['date_joined'] as String?,
  first_name: json['first_name'] as String?,
  groups: json['groups'] as String?,
  is_active: json['is_active'] as String?,
  is_staff: json['is_staff'] as String?,
  is_superuser: json['is_superuser'] as String?,
  last_login: json['last_login'] as String?,
  last_name: json['last_name'] as String?,
  user_permissions: json['user_permissions'] as String?,
  bio: json['bio'] as String?,
  job_title: json['job_title'] as String?,
);

Map<String, dynamic> _$UserDataToJson(UserData instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'profile_url': instance.profile_url,
  'password': instance.password,
  'username': instance.username,
  'email': instance.email,
  'mobile_number': instance.mobile_number,
  'date_joined': instance.date_joined,
  'first_name': instance.first_name,
  'groups': instance.groups,
  'is_active': instance.is_active,
  'is_staff': instance.is_staff,
  'is_superuser': instance.is_superuser,
  'last_login': instance.last_login,
  'last_name': instance.last_name,
  'user_permissions': instance.user_permissions,
  'bio': instance.bio,
  'job_title': instance.job_title,
};

ErrorToken _$ErrorTokenFromJson(Map<String, dynamic> json) => ErrorToken(
  detail: json['detail'] as String,
  code: json['code'] as String,
  messages:
      (json['messages'] as List<dynamic>)
          .map((e) => Message.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$ErrorTokenToJson(ErrorToken instance) =>
    <String, dynamic>{
      'detail': instance.detail,
      'code': instance.code,
      'messages': instance.messages,
    };

Message _$MessageFromJson(Map<String, dynamic> json) => Message(
  tokenClass: json['tokenClass'] as String,
  tokenType: json['tokenType'] as String,
  message: json['message'] as String,
);

Map<String, dynamic> _$MessageToJson(Message instance) => <String, dynamic>{
  'tokenClass': instance.tokenClass,
  'tokenType': instance.tokenType,
  'message': instance.message,
};

Error _$ErrorFromJson(Map<String, dynamic> json) =>
    Error(error: json['error'] as String);

Map<String, dynamic> _$ErrorToJson(Error instance) => <String, dynamic>{
  'error': instance.error,
};

ChatConvo _$ChatConvoFromJson(Map<String, dynamic> json) => ChatConvo(
  id: json['id'] as String,
  fromuserid: json['fromuserid'] as String,
  userid: json['userid'] as String,
  photo: json['photo'] as String,
  name: json['name'] as String,
  message: (json['message'] as List<dynamic>).map((e) => e as String).toList(),
  date_send: json['date_send'] as String,
);

Map<String, dynamic> _$ChatConvoToJson(ChatConvo instance) => <String, dynamic>{
  'id': instance.id,
  'fromuserid': instance.fromuserid,
  'userid': instance.userid,
  'photo': instance.photo,
  'name': instance.name,
  'message': instance.message,
  'date_send': instance.date_send,
};

Conversation _$ConversationFromJson(Map<String, dynamic> json) => Conversation(
  profile: Profile.fromJson(json['profile'] as Map<String, dynamic>),
  chat: Chat.fromJson(json['chat'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ConversationToJson(Conversation instance) =>
    <String, dynamic>{'profile': instance.profile, 'chat': instance.chat};

Chat _$ChatFromJson(Map<String, dynamic> json) => Chat(
  user: ChatMate.fromJson(json['user'] as Map<String, dynamic>),
  chatMate: ChatMate.fromJson(json['chatMate'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ChatToJson(Chat instance) => <String, dynamic>{
  'user': instance.user,
  'chatMate': instance.chatMate,
};

ChatMate _$ChatMateFromJson(Map<String, dynamic> json) => ChatMate(
  id: json['id'] as String,
  fromuserid: json['fromuserid'] as String,
  touserid: json['touserid'] as String,
  usermessage: json['usermessage'] as String,
  isUser: json['isUser'] as bool,
  dateSend: DateTime.parse(json['dateSend'] as String),
);

Map<String, dynamic> _$ChatMateToJson(ChatMate instance) => <String, dynamic>{
  'id': instance.id,
  'fromuserid': instance.fromuserid,
  'touserid': instance.touserid,
  'usermessage': instance.usermessage,
  'isUser': instance.isUser,
  'dateSend': instance.dateSend.toIso8601String(),
};

SendMessage _$SendMessageFromJson(Map<String, dynamic> json) => SendMessage(
  fromuserid: json['fromuserid'] as String,
  touserid: json['touserid'] as String,
  usermessage: json['usermessage'] as String,
  date_send: json['date_send'] as String,
);

Map<String, dynamic> _$SendMessageToJson(SendMessage instance) =>
    <String, dynamic>{
      'fromuserid': instance.fromuserid,
      'touserid': instance.touserid,
      'usermessage': instance.usermessage,
      'date_send': instance.date_send,
    };

ConversationUsersData _$ConversationUsersDataFromJson(
  Map<String, dynamic> json,
) => ConversationUsersData(
  chat: Chat.fromJson(json['chat'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ConversationUsersDataToJson(
  ConversationUsersData instance,
) => <String, dynamic>{'chat': instance.chat};
