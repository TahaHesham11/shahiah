import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../core/models/home/categories_model.dart';
import '../../../../core/models/home/families_model.dart';

part 'new_home_state.dart';

class NewHomeCubit extends Cubit<NewHomeState> {
  final Repository repo;
  NewHomeCubit(this.repo) : super(NewHomeInitial());
  static NewHomeCubit of(context) => BlocProvider.of(context);

  TextEditingController searchController = TextEditingController();

  void init() {
    getHomeFamilies();
    getHomeCategories();
  }

  FamiliesResponse? familiesResponse;
  Future<void> getHomeFamilies() async {
    emit(GetFamiliesLoadingState());
    final f = await repo.getHomeFamilies();
    f.fold(
      (l) => emit(GetFamiliesErrorState(l)),
      (r) {
        familiesResponse = r;
        emit(GetFamiliesSuccessState());
      },
    );
  }

  CategoriesResponse? categoriesResponse;
  Future<void> getHomeCategories() async {
    emit(GetCategoriesLoadingState());
    final f = await repo.getHomeCategories();
    f.fold(
      (l) => emit(GetCategoriesErrorState(l)),
      (r) {
        categoriesResponse = r;
        emit(GetCategoriesSuccessState());
      },
    );
  }

// Future<void> search(String value) async {
//   emit(HomeSearchLoadingState());
//   // final f = repo.search(value);
//   final f = await repo.getCountries();
//   f.fold(
//     (l) => emit(HomeSearchErrorState(l)),
//     (r) {
//       emit(HomeSearchSuccessState());
//     },
//   );
// }
}
