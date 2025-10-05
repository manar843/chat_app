import 'package:chat_app/main.dart';
import 'package:chat_app/services/chat_service.dart';
import 'package:chat_app/views/private_chat.dart';
import 'package:chat_app/widgets/user_item.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = 'home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    appBrain.getUsers();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Users List", style: TextStyle(color: Colors.white)),
        centerTitle: false,
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Expanded(
            child: ValueListenableBuilder(
              valueListenable: appBrain.users,
              builder: (context, value, child) {
                return ListView.builder(
                  itemCount: appBrain.users.value.length,
                  itemBuilder: (context, index) {
                    final model = appBrain.users.value[index];
                    return GestureDetector(
                      onTap: () async {
                        //creates id

                        final chatId = ChatService.createChatId(model.id);

                        //check if id already exists

                        final doesExists = await ChatService.doesIdExist(
                          chatId,
                        );

                        if (doesExists) {
                          print("chat already exist");

                          //if exists => Navigate only
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  PrivateChatScreen(chatId: chatId),
                            ),
                          );
                        } else {
                          print("creating new chat and navigating");

                          //if new => create document then navigate
                          await ChatService.createChat(chatId);

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  PrivateChatScreen(chatId: chatId),
                            ),
                          );
                        }
                      },
                      child: UserItem(userModel: model),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
