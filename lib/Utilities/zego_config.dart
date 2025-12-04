// Simple Zego configuration helper.
// Replace the placeholders below with your Zego AppID and AppSign (or implement token generation).

class ZegoConfig {
  // Use either appID/appSign pair or server-generated token depending on your Zego setup.
  // Set these values before running the call screen.
  static const String appID = '962405260'; // e.g. "123456789"
  static const String appSign =
      'b480a5a89be34bbd2002a2b1cc3ee27e682e67ae65a623a2a65c0882a0f1320c'; // AppSign (for client-side quick tests only)

  // If you use token-based authentication, implement a server endpoint that returns
  // a valid token and call it from your app before joining a room.
  // static Future<String> fetchToken(...) async { ... }
}
