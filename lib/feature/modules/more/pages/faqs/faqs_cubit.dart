part of '../../more_imports.dart';

class FaqsCubit extends Cubit<FaqsState> {
  final Repository repository;

  FaqsCubit(this.repository) : super(InitialFaqsState());

  static FaqsCubit of(context) => BlocProvider.of(context);
  FaqsResponse? faqs;

  void getFaqs() async {
    emit(LoadingFaqsState());
    final f = await repository.getFaqs();
    f.fold(
      (l) => emit(ErrorFaqsState()),
      (r) {
        faqs = r;
        emit(SuccessFaqsState());
      },
    );
  }

  // void toggleFAQ(int index) {
  //   if (faqs != null && index >= 0 && index < faqs!.length) {
  //     faqs![index].isOpen = !faqs![index].isOpen;
  //     emit(FaqsUpdatedState());
  //   }
  // }
}
