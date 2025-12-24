import 'package:bloc_clean_coding/bloc/login_bloc.dart';
import 'package:bloc_clean_coding/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import 'widget/widgets.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final emailFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginBloc(loginRepository: getIt()),
      child: Scaffold(
        appBar: AppBar(
          title:  Text("Login".tr),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ElevatedButton(onPressed: (){
                    if(Get.locale == const Locale('en', 'US')){
                      Get.updateLocale(const Locale('gu'));
                    }else{
                      Get.updateLocale(const Locale('en', 'US'));
                    }
                  }, child: const Text("Localization")),
                  EmailInputWidget(emailFocusNode: emailFocusNode,),
                  const SizedBox(height: 20,),
                  PasswordInputWidget(passwordNode: passwordFocusNode,),
                  const SizedBox(height: 50,),
                  LoginButton(formKey: _formKey,),
                ],
              )),
        ),
      ),
    );
  }
}
