// import 'package:flutter_bloc/flutter_bloc.dart';
//
// part 'terms_state.dart';
//
// class TermsCubit extends Cubit<TermsState> {
//   TermsCubit(this.api) : super(TermsInitial());
//   final ApiConsumer api;
//
//   static TermsCubit of(context) => BlocProvider.of(context);
//
//   late bool isCheck = false;
//
//   void changeCheck() {
//     isCheck = !isCheck;
//     emit(ChangeCheckState());
//   }
//
//   // void getTerms()async{
//   //   try{
//   //
//   //     final response  = await api.get(
//   //       'https://api.shahiah.com/api/settings',
//   //       queryParameters: {
//   //         "page":"terms",
//   //       }
//   //     );
//   //     if(response.s){
//   //
//   //     }
//   //
//   //   }catch(e,p){
//   //
//   //   }
//   // }
// }
