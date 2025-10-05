import 'package:flutter/material.dart';

import '../model/user_model.dart';

class UserItem extends StatelessWidget {

  UserModel userModel;
  UserItem({ required this.userModel});
 @override
  Widget build(BuildContext context) {
    var sizeScreen = MediaQuery.of(context).size;
    return Column(
      children: [
        Row(
          children: [
            Icon(Icons.person),
            SizedBox(width: sizeScreen.width * .08),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text(userModel.userName),
                Text(userModel.email)],
            ),
            Spacer(),
            IconButton(onPressed: () {}, icon: Icon(Icons.arrow_forward_ios)),
          ],
        ),
        Divider(),
      ],
    );
  }
}
