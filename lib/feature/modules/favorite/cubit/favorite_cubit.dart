import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/alert_message.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../core/models/favorites_response.dart';

part 'favorite_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  final Repository repo;
  FavoritesCubit(this.repo) : super(FavoritesInitial());
  static FavoritesCubit of(context) => BlocProvider.of(context);

  TextEditingController searchController = TextEditingController();

  FavoritesResponse? model;
  Future<void> getFavorites() async {
    emit(GetFavoritesLoadingState());
    final f = await repo.getFavorites();
    f.fold(
      (l) => emit(GetFavoritesErrorState(l)),
      (r) {
        model = r;
        emit(GetFavoritesSuccessState());
      },
    );
  }

  Future<void> toggleFavoriteFamilies(String id) async {
    emit(ToggleFavoriteFamiliesLoadingState());
    final f = await repo.toggleFavoriteFamilies(id);
    f.fold(
      (l) => emit(ToggleFavoriteFamiliesErrorState(l)),
      (r) {
        showSuccessToast(NamedNavigatorImpl.context, msg: r.message);
        getFavorites();
        emit(ToggleFavoriteFamiliesSuccessState());
      },
    );
  }

  int selectedIndex = 0;
  int? selectedCategoryId;
  void changeSelectedIndex(int index, int id) {
    selectedIndex = index;
    selectedCategoryId = id;
    emit(ChangeSelectedIndexState());
  }
}
