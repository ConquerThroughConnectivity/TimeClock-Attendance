import 'package:attendance/Models/users.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class SocketService {
  late IO.Socket socket;


   void connect(Function(Map<String, dynamic>) onNewData) {
    socket = IO.io('https://timeclock-attendance.onrender.com/users', <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': false,
    });

    socket.connect();

    socket.onConnect((_) {
      print('Socket connected');
    });

    socket.on('new_message', (data) {
       final user = Users.fromJson(Map<String, dynamic>.from(data));
      onNewData(user as Map<String, dynamic>);
    });

    socket.onDisconnect((_) {
      print('Socket disconnected');
    });
  }

  void sendMessage(String message) {
    socket.emit('send_message', {'text': message});
  }
   void sendUser(dynamic userJson) {
    socket.emit('send_user', userJson);
  }

  void dispose() {
    socket.dispose();
  }
}
