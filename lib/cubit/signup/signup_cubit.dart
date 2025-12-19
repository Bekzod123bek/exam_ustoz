import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {

  SignupCubit() : super(SignupInitialState());

  Future<void> signup({
    required String email,
    required String password,
  }) async {
    try {
      final result = await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password).onError((eror,stackTree){
        throw FirebaseAuthException(code: "404");




      });
      
      if (result.user != null) {
        emit(SignupSuccessState());
      }

      }
    catch (e) {
      emit(SignupErrorState());
      print('Error: $e');

    }
    }
    


    }