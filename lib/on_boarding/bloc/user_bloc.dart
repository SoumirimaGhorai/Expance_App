import 'package:expance_app/data/local/helper/db_helper.dart';
import 'package:expance_app/on_boarding/bloc/user_event.dart';
import 'package:expance_app/on_boarding/bloc/user_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserBloc extends Bloc<UserEvent, UserState>{
  DbHelper dbHelper;
  UserBloc({required this.dbHelper}) : super(UserInitialState()){

    on<RegisterUserEvent>((event, emit) async{

      emit(UserLoadingState());

      int check = await dbHelper.createUser(newUser: event.mUser);

      if(check==1){
        emit(UserSuccessState());
      } else if(check==2){
        emit(UserFailureState(errorMsg: "Something went wrong"));
      } else {
        emit(UserFailureState(errorMsg: "Email already exists.."));
      }


    });

    on<LoginUserEvent>((event, emit) async{
      emit(UserLoadingState());

      int check = await dbHelper.authenticateUser(email: event.email, pass: event.pass);

      if(check==1){
        emit(UserSuccessState());
      } else if(check==2){
        emit(UserFailureState(errorMsg: "Password incorrect"));
      } else {
        emit(UserFailureState(errorMsg: "Email not found"));
      }


    });

  }

}