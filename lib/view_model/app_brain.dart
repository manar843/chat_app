
import 'package:chat_app/services/chat_service.dart';
import 'package:flutter/widgets.dart';

import '../model/user_model.dart';

class AppBrain {

  ValueNotifier<List<UserModel>> users = ValueNotifier([]);


  void getUsers()async{
    //Call function from chatservice

    final serviceUsers = await ChatService.getUsers();

    users.value = serviceUsers;

  }

}