// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatMessage _$ChatMessageFromJson(Map<String, dynamic> json) => ChatMessage(
  id: json['id'] as String,
  fromuserid: json['fromuserid'] as String,
  touserid: json['touserid'] as String,
  usermessage: json['usermessage'] as String,
  isUser: json['isUser'] as bool,
  date_send: DateTime.parse(json['date_send'] as String),
);

Map<String, dynamic> _$ChatMessageToJson(ChatMessage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fromuserid': instance.fromuserid,
      'touserid': instance.touserid,
      'usermessage': instance.usermessage,
      'isUser': instance.isUser,
      'date_send': instance.date_send.toIso8601String(),
    };

BodyAddConversation _$BodyAddConversationFromJson(Map<String, dynamic> json) =>
    BodyAddConversation(
      fromuserid: json['fromuserid'] as String,
      touserid: json['touserid'] as String,
      usermessage: json['usermessage'] as String,
      date_send: json['date_send'] as String,
    );

Map<String, dynamic> _$BodyAddConversationToJson(
  BodyAddConversation instance,
) => <String, dynamic>{
  'fromuserid': instance.fromuserid,
  'touserid': instance.touserid,
  'usermessage': instance.usermessage,
  'date_send': instance.date_send,
};
