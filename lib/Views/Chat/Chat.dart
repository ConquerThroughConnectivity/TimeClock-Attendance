import 'package:attendance/Controllers/chat.dart';
import 'package:attendance/Controllers/pages.dart';
import 'package:attendance/Controllers/time_clock.dart';
import 'package:attendance/Utilities/SharedPref.dart';

import 'package:attendance/Views/pages.dart';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:input_history_text_field/input_history_text_field.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';

class ChatProfileTile extends StatelessWidget {
  final String fromuserid;
  final String touserid;
  final String avatarUrl;
  final String name;
  final String lastMessage;
  final String time;
  final bool isOnline;
  final int count;

  const ChatProfileTile({
    Key? key,
    required this.avatarUrl,
    required this.name,
    required this.lastMessage,
    required this.time,
    this.isOnline = false,
    required this.count,
    required this.fromuserid,
    required this.touserid,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      leading: Stack(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.grey.shade800,
            // ignore: unnecessary_null_comparison
            backgroundImage:
                avatarUrl == ""
                    ? const AssetImage("lib/Assets/Image/background.jpeg")
                        as ImageProvider
                    : NetworkImage(avatarUrl),
          ),
          if (isOnline)
            Positioned(
              bottom: 2,
              right: 2,
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
              ),
            ),
        ],
      ),
      title: Text(
        name,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        lastMessage,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(color: Colors.grey[600]),
      ),
      trailing: Column(
        children: [
          Text(time, style: TextStyle(fontSize: 12, color: Colors.black)),
          SizedBox(height: 10),
          Container(
            width: 20,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(20)),
              color: Colors.blueAccent,
            ),
            child: Center(
              child: Text(
                count.toString(),
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (context) =>
                    ChatConversation(touserid, fromuserid, name, avatarUrl),
          ),
        );
      },
    );
  }
}

class SearchUser extends ConsumerStatefulWidget {
  const SearchUser({super.key});

  @override
  ConsumerState<SearchUser> createState() => _SearchUserState();
}

class _SearchUserState extends ConsumerState<SearchUser> {
  final TextEditingController query = TextEditingController();

  @override
  void dispose() {
    query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String? id = SharedPrefService.getString("id");
    final searchResult = ref.watch(searchUserProvider(query.text));

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => Pages()),
            );
            WidgetsBinding.instance.addPostFrameCallback((_) {
              ref.read(pagesControllerProvider.notifier).setPage(2);
              ref.read(pageWidgetControllerProvider).jumpToPage(2);
            });
          },
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text("Search User"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: query,
              onChanged:
                  (value) =>
                      setState(() {}), // triggers re-build on text change
              decoration: InputDecoration(
                hintText: "Search by email or name",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: searchResult.when(
                data: (data) {
                  if (data.isEmpty) {
                    return const Center(child: Text("No users found"));
                  }
                  return ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: CircleAvatar(
                          radius: 30,
                          backgroundImage:
                              data[index].profile_url == null
                                  ? AssetImage(
                                    "lib/Assets/Image/background.jpeg",
                                  )
                                  : NetworkImage(data[index].profile_url!),
                        ),
                        title: Text(
                          data[index].username!,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(data[index].email!),

                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) => ChatConversation(
                                    data[index].id!,
                                    id!,
                                    data[index].username!,
                                    data[index].profile_url!,
                                  ),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
                error: (err, stack) => Center(child: Text("Error: $err")),
                loading: () => const Center(child: CircularProgressIndicator()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Chat extends ConsumerWidget {
  const Chat({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String? id = SharedPrefService.getString("id");
    print(id!);
    final getConversation = ref.watch(getConversationProvider(id));
    // Get the length of the conversation data, default to 0 if data is null
    int conversationLength = 0;
    getConversation.when(
      data: (data) {
        conversationLength = data.length;
      },
      loading: () {},
      error: (_, __) {},
    );

    return Scaffold(
      // floatingActionButton: Container(
      //   height: 70,
      //   width: 70,
      //   decoration: BoxDecoration(
      //     color: Colors.white,
      //     borderRadius: BorderRadius.circular(100),
      //   ),
      //   child: IconButton(onPressed: () async {}, icon: Icon(Icons.add)),
      // ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            opacity: 0.3,
            image: AssetImage('lib/Assets/Image/background3.jpg'),
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(left: 10, top: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Messages",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      Text(
                        "${conversationLength} Conversations",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 15),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.only(left: 20, right: 20),
              constraints: BoxConstraints(
                maxWidth: double.infinity,
                maxHeight: 40,
              ),
              child: TextField(
                onTap:
                    () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => SearchUser()),
                    ),
                decoration: InputDecoration(hintText: "Search User"),
              ),
            ),

            getConversation.when(
              data: (data) {
                return Expanded(
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height,
                    width: double.infinity,
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: data.length,
                      padding: EdgeInsets.only(bottom: 20),
                      scrollDirection: Axis.vertical,
                      itemBuilder: (context, index) {
                        return ChatProfileTile(
                          avatarUrl: data[index].photo,
                          name: data[index].name,
                          lastMessage: data[index].message.last,
                          time: data[index].date_send.toString(),
                          count: data[index].message.length - 1,
                          touserid: data[index].userid,
                          fromuserid: data[index].fromuserid,
                        );
                      },
                    ),
                  ),
                );
              },
              error: (Object error, StackTrace stackTrace) {
                return Center(
                  child: Container(
                    color: Colors.transparent,
                    child: Lottie.asset(
                      'lib/Assets/Lottie/nodata3.json',
                      height: MediaQuery.of(context).size.height / 4,
                      repeat: true,
                      reverse: false,
                      animate: true,
                    ),
                  ),
                );
              },
              loading: () {
                return Center(
                  child: Container(
                    child: Lottie.asset(
                      'lib/Assets/Lottie/loading1.json',
                      height: MediaQuery.of(context).size.height / 2,
                      repeat: true,
                      reverse: false,
                      animate: true,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class ChatConversation extends ConsumerWidget {
  final String touserid;
  final String fromuserid;
  final String name;
  final String url;
  const ChatConversation(
    this.touserid,
    this.fromuserid,
    this.name,
    this.url, {
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final getChat = ref.watch(userChatProvider(fromuserid, touserid));
    TextEditingController controller = TextEditingController();
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      bottomNavigationBar: AnimatedPadding(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        padding: EdgeInsets.only(bottom: bottomInset),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          color: Colors.white,
          child: Row(
            children: [
              // 🔍 Or 📎 Attachment button
              IconButton(
                icon: const Icon(Icons.emoji_emotions_outlined),
                onPressed: () {},
              ),

              // ✏️ Text field
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: "Type a message...",
                    filled: true,
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                  ),
                  textInputAction: TextInputAction.send,
                  onSubmitted: (value) {
                    if (value.trim().isNotEmpty) {
                      // Add send logic here
                      print("Sent: $value");
                      controller.clear();
                    }
                  },
                ),
              ),

              // 📤 Send button
              IconButton(
                icon: const Icon(Icons.send, color: Colors.blue),
                onPressed: () {
                  if (controller.text.trim().isNotEmpty) {
                    ref.read(
                      addConversationProvider(
                        fromuserid,
                        touserid,
                        controller.text,
                        DateFormat('yyyy-MM-dd').format(DateTime.now()),
                      ),
                    );
                    ref.read(
                      SentMessageProvider(
                        fromuserid,
                        touserid,
                        controller.text,
                        DateFormat('yyyy-MM-dd').format(DateTime.now()),
                      ),
                    );
                    print("Sent: ${controller.text}");
                    controller.clear();
                  }
                },
              ),
            ],
          ),
        ),
      ),

      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 15),
            Padding(
              padding: EdgeInsetsGeometry.only(left: 10, right: 10, top: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Pages(),
                                ),
                              );
                              ref
                                  .read(pagesControllerProvider.notifier)
                                  .setPage(2);

                              ref
                                  .read(pageWidgetControllerProvider)
                                  .jumpToPage(2);
                            },
                            icon: Icon(Icons.arrow_back),
                          ),
                          CircleAvatar(
                            radius: 30,
                            backgroundImage: NetworkImage(url),
                          ),
                        ],
                      ),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [Text(name), Text("online")],
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          // create a call id and navigate to the call screen
                        
                        },
                        icon: Icon(Icons.call),
                      ),
                      IconButton(
                        onPressed: () {
                       
                        },
                        icon: Icon(Icons.videocam),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Divider(thickness: 0.5, color: Colors.grey),
            getChat.when(
              data: (data) {
                return Padding(
                  padding: EdgeInsetsGeometry.only(left: 10, right: 10),
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height,
                    width: double.infinity,
                    child: ListView.builder(
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        return Align(
                          alignment:
                              data[index].isUser == true
                                  ? Alignment.centerRight
                                  : Alignment.centerLeft,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: MediaQuery.of(context).size.width / 1.8,
                                margin: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                padding: const EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                  color:
                                      data[index].isUser == true
                                          ? Colors.blue
                                          : Colors.grey,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  data[index].usermessage,
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(data[index].date_send.toString()),
                                  Icon(
                                    Icons.check,
                                    size: 15,
                                    color: Colors.green,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
              error: (Object error, StackTrace stackTrace) {
                return Container();
              },
              loading: () {
                return Center(
                  child: Container(
                    child: Lottie.asset(
                      'lib/Assets/Lottie/loading1.json',
                      height: MediaQuery.of(context).size.height / 1,
                      repeat: true,
                      reverse: false,
                      animate: true,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
