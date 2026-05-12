import 'package:acne_detection/feature/auth/data/model/sign_up_model.dart';
import 'package:acne_detection/feature/auth/data/repos/sign_up_repo/sign_up_repo.dart';
import 'package:bloc/bloc.dart';

import 'package:equatable/equatable.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final SignUpRepo signUpRepo;
  
  SignUpCubit(this.signUpRepo) : super(SignUpInitial());
  Future<void>signUp({ required String name,
    required String email,
    required String password,
})async{
       emit(SignUpLoading());

final user = await signUpRepo.register(name: name, email: email, password: password, );
user.fold((failure)=>emit(SignUpFailure(errorMessage: failure.message)), (user)=>emit(SignUpSuccess(userModel: user)));

    }
}
