import 'package:bloc_clean_coding/bloc/login_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../../bloc/login_event.dart';
import '../../../bloc/login_state.dart';
class PasswordInputWidget extends StatelessWidget {
  final FocusNode passwordNode;
  const PasswordInputWidget({super.key, required this.passwordNode});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginState>(
      buildWhen: (current, previous ) => current.password != previous.password,
      builder: (context, state) {
        print("password build");
      return TextFormField(
        keyboardType: TextInputType.emailAddress,
        obscureText: true,
        focusNode: passwordNode,
        decoration: InputDecoration(
            hintText: "Password".tr,
            border: OutlineInputBorder()
        ),
        onChanged: (passwordvalue){
          context.read<LoginBloc>().add(PasswordChanged(password: passwordvalue));
        },
        validator: (value){
          if(value!.isEmpty){
            return 'Enter_Password'.tr ;
          }
          if(value.length < 6){
            return 'please_enter_password'.tr;
          }
          return null ;
        },
        onFieldSubmitted: (value){},
      );
    },);
  }
}
