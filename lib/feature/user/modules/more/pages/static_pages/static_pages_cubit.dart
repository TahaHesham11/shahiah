part of '../../more_imports.dart';

class StaticPagesCubit extends Cubit<StaticPagesState> {
  final Repository repository;

  StaticPagesCubit(this.repository) : super(InitialAboutUsState());

  static StaticPagesCubit of(context) => BlocProvider.of(context);

  ContentData? data;

  void getStaticPages(int value) async {
    emit(LoadingAboutUsState());
    final f = await repository.getStaticPages(value);
    f.fold(
      (l) => emit(ErrorAboutUsState(l.toString())),
      (r) {
        data = r.data;
        emit(SuccessAboutUsState());
      },
    );
  }
}

enum StaticPages {
  about(1),
  terms(2),
  privacy(4);

  final int value;
  const StaticPages(this.value);
}
