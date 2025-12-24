
import 'package:get/get.dart';
import 'package:get/get_navigation/src/root/internacionalization.dart';

class Languages extends Translations{
  @override

  Map<String, Map<String, String>> get keys => {
    'en_US' : {
      'Login' : 'Login',
      'Email' : 'Email',
      'Password' : 'Password',
      'Enter_Password' : 'Enter Password',
      'Enter_Email' : 'Enter Email',
      'please_enter_email': 'Email is not correct',
      'please_enter_password' : 'please enter password greater then 6 char'


    },
    'gu' : {
      'Login' : 'લૉગિન',
      'Email' : 'ઇમેઇલ',
      'Password' : 'પાસવર્ડ',
      'Enter_Password' : 'પાસવર્ડ દાખલ કરો',
      'Enter_Email' : 'ઈમેલ દાખલ કરો',
      'please_enter_email': 'ઇમેઇલ સાચો નથી.',
      'please_enter_password' : 'કૃપા કરીને 6 અક્ષર કરતાં મોટો પાસવર્ડ દાખલ કરો'

    },
  };
}