
import 'package:bloc_clean_coding/models/user/user_model.dart';

abstract class LoginRepository {
  @override
  Future<UserModel> loginApi(dynamic data);
}