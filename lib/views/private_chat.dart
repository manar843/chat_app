import 'package:chat_app/widgets/chat_bubble.dart';
import 'package:flutter/material.dart';

import '../model/msg_model.dart';
import '../services/chat_service.dart';
import '../widgets/custom_textfield.dart';

class PrivateChatScreen extends StatefulWidget {
 static const String routeName='PrivateChatScreen';
 final String chatId;
 PrivateChatScreen({required this.chatId});

  @override
  State<PrivateChatScreen> createState() => _PrivateChatScreenState();
}

class _PrivateChatScreenState extends State<PrivateChatScreen> {
  var msgController=TextEditingController();
  late Stream<List<MessageModel>> chat_stream;
  @override
  void initState() {
    chat_stream = ChatService.getChatStream(widget.chatId);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Receiver name",style:
      TextStyle(color: Colors.white),),backgroundColor: Colors.grey,),
      body: Column(
        children: [
          Expanded(
              child: StreamBuilder<Object>(
                  stream: chat_stream,
                  builder: (context, snapshot) {
                    return ListView(
                      padding: EdgeInsets.only(top:  15,right: 8,left: 8),
                      children: [
                        ChatBubble(isMe: true),
                        ChatBubble(isMe: false),
                      ],
                    );
                  }
              )
          ),

          Container(
              padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(33)
            ),
             child: Row(
               children: [
                 Expanded(child: CustomTextField(hintText: 'Enter message',
                   labelText: 'Enter message',  controller: msgController,))
               , IconButton(onPressed:  (){}, icon: Icon(Icons.send,size: 40,)
                   ,color: Colors.blueAccent,)
               ],
             ),
          )
        ],
      ),
    );
  }
}