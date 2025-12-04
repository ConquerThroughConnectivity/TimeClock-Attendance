
import 'package:json_annotation/json_annotation.dart';
part 'chat.g.dart';

@JsonSerializable()
class ChatMessage {
    String id;
    String fromuserid;
    String touserid;
    String usermessage;
    bool isUser;
    DateTime date_send;
    ChatMessage({
        required this.id,
        required this.fromuserid,
        required this.touserid,
        required this.usermessage,
        required this.isUser,
        required this.date_send,
    });
  factory ChatMessage.fromJson(Map<String, dynamic> json) => _$ChatMessageFromJson(json);
  Map<String, dynamic> toJson() => _$ChatMessageToJson(this);
}


@JsonSerializable()
class BodyAddConversation {
  String fromuserid;
  String touserid;
  String usermessage;
  String date_send;

  BodyAddConversation({
    required this.fromuserid,
    required this.touserid,
    required this.usermessage,
    required this.date_send,
  });

  factory BodyAddConversation.fromJson(Map<String, dynamic> json) => _$BodyAddConversationFromJson(json);
  Map<String, dynamic> toJson() => _$BodyAddConversationToJson(this);
}






