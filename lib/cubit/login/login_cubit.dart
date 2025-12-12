import 'package:bloc/bloc.dart';
import 'package:exam/cubit/login/login_state.dart';
import 'package:exam/service/storage_service.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitialState());

  Future<void> login({required String email, required String password}) async {
    emit(LoginLoadingState());
    await Future.delayed(Duration(seconds: 2));
    try {
      if (email.isNotEmpty && password.isNotEmpty) {
        print('if ga kirdi $email $password');
        StorageService.writeData(key: 'email', data: email);
        StorageService.writeData(key: 'password', data: password);
        emit(LoginSuccessState());
      } else {
        emit(LoginErrorState());
      }
    } catch (e) {
      emit(LoginErrorState());
    }
  }
}
