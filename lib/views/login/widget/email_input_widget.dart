import 'package:bloc_clean_coding/bloc/login_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../../bloc/login_event.dart';
import '../../../bloc/login_state.dart';
import '../../../utils/validations.dart';
class EmailInputWidget extends StatelessWidget {
  final FocusNode emailFocusNode;
  const EmailInputWidget({super.key, required this.emailFocusNode});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginState>(
      buildWhen: (current, previous) => current.email != previous.email,
        builder: (context, state) {
          return TextFormField(
            keyboardType: TextInputType.emailAddress,
            focusNode: emailFocusNode,
            decoration: InputDecoration(
                hintText: "Email".tr,
                border: const OutlineInputBorder()
            ),
            onChanged: (emailvalue){
              context.read<LoginBloc>().add(EmailChanged(email: emailvalue));
            },
            validator: (value){
              if(value!.isEmpty){
                return 'Enter_Email'.tr;
              }
              if(!Validations.emailValidator(value)){
                return 'please_enter_email'.tr;
              }
              return null ;
            },
            onFieldSubmitted: (value){},
          );
        },
    );
  }
}
