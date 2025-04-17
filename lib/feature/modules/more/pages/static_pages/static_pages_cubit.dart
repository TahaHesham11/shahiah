part of '../../more_imports.dart';

class StaticPagesCubit extends Cubit<StaticPagesState> {
  final Repository repo;

  StaticPagesCubit(this.repo) : super(InitialAboutUsState());

  static StaticPagesCubit of(context) => BlocProvider.of(context);

  // void getStaticPages(dynamic value) async {
  //   emit(LoadingAboutUsState());
  //   final f = await repo.getStaticPages(value);
  //   f.fold(
  //     (l) => emit(ErrorAboutUsState(l.toString())),
  //     (r) {
  //       data = r.data;
  //       emit(SuccessAboutUsState());
  //     },
  //   );
  // }

  SettingsResponse? model;
  Future<void> getSetting([SettingsStatus? page]) async {
    emit(LoadingAboutUsState());
    final f = await repo.getSetting(page);
    f.fold(
      (l) => emit(ErrorAboutUsState(l.toString())),
      (r) {
        model = r;
        emit(SuccessAboutUsState());
      },
    );
  }
}
