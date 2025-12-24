import 'package:flutter/material.dart';

import '../../../config/routes/routes_name.dart';
import '../../../services/storage/local_storage.dart';
class LogoutWidget extends StatelessWidget {
  const LogoutWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: (){
      LocalStorage localStorage = LocalStorage();
      localStorage.clearValue("isLogin").then((value){
        localStorage.clearValue("isLogin").then((value){
          Navigator.pushNamed(context, RoutesName.loginScreen) ;
        });

      });
    }, icon: const Icon(Icons.logout));
  }
}
