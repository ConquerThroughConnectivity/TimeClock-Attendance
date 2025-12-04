import 'package:attendance/Models/chat.dart';
import 'package:attendance/Models/login.dart';
import 'package:attendance/Models/timeclock.dart' hide Users;
import 'package:attendance/Models/users.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'rest_client.g.dart';

@RestApi(baseUrl: "https://timeclock-attendance.onrender.com/")
abstract class RestClient {
  factory RestClient(Dio dio, {String baseUrl}) = _RestClient;

  @POST("/login")
  Future<Login> login(@Body() LoginRequest login);

  @GET("/users")
  Future<List<Users>> users();

  @POST("/clockIn")
  Future<UserClockInOut> clockIn(@Body() TimeIn timein);

  @POST("/clockOut/{id}")
  Future<List<UserClockInOut>> clockOut(
    @Path("id") String id,
    @Body() TimeOut timeout,
  );

  @POST("/chat")
  Future<ConversationUsersData> chat(@Body() SendMessage chat);



  @GET("/getuserclockinout/{id}")
  Future<List<UserClockInOut>> getuserclockinout(@Path("id") String userId);

  @GET("/getclockinbydate/{id}/{date}")
  Future<UserClockInOut> getclockinbydate(
    @Path("id") String id,
    @Path("date") String date,
  );

  @GET("/profileOverview/{id}")
  Future<ProfileOverView> profileOverview(@Path("id") String id);



  @GET("/getUserchat/{fromuserid}/{touserid}")
  Future<List<ChatMessage>> getUserchat(
    @Path("fromuserid") String fromuserid,
    @Path("touserid") String touserid,
  );

  @POST("/addconversation")
  Future<ConversationUsersData> addconversation(@Body() BodyAddConversation convo);

  @GET("/getToUserchat/{id}")
  Future<List<ChatMessage>> getToUserchat(@Path("id") String id);

  @GET("/getConversation/{id}")
  Future<List<ChatConvo>> getConversation(@Path("id") String id);

  @POST("/updateUser/{id}")
  Future<Users> updateUser(@Body() Users user, @Path("id") String id);

  @POST("/register")
  Future<User> register(@Body() User user);

  @GET("/searchUser/{email}")
  Future<List<Users>> searchUser(@Path("email") String email);

  
  




}
