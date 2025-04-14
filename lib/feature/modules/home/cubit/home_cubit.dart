import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/alert_message.dart';
import '../../../../core/helpers/di/di.dart';
import '../../../../core/helpers/local/user_preferences/user_preferences_helper.dart';
import '../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../core/models/home/categories_model.dart';
import '../../../../core/models/home/families_details_model.dart';
import '../../../../core/models/home/families_model.dart';
import '../../../../core/models/home/products_model.dart';
import '../../../../core/models/home/slider_res.dart';
import '../../../../core/models/home/statistics_model.dart';
import '../../more/more_imports.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final Repository repo;
  HomeCubit(this.repo) : super(HomeInitial());
  static HomeCubit of(context) => BlocProvider.of(context);

  TextEditingController searchController = TextEditingController();

  Future<void> init() async {
    await getHomeSlider();
    await getHomeFamilies();
    await getHomeCategories();
    await getHomeProducts();
  }

  int currentIndex = 0;
  SliderResponse? sliderResponse;
  Future<void> getHomeSlider() async {
    emit(GetFamiliesLoadingState());
    final f = await repo.getHomeSlider();
    f.fold(
      (l) => emit(GetFamiliesErrorState(l)),
      (r) {
        sliderResponse = r;
        emit(GetFamiliesSuccessState());
      },
    );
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

  ProductsResponse? productsResponse;
  Future<void> getHomeProducts(
      {String? category, String? name, String? region, String? city}) async {
    emit(GetProductsLoadingState());
    final f = await repo.getHomeProducts(
        category: category, name: name, region: region, city: city);
    f.fold(
      (l) => emit(GetProductsErrorState(l)),
      (r) {
        productsResponse = r;
        emit(GetProductsSuccessState());
      },
    );
  }

  FamiliesDetailsResponse? familiesDetailsResponse;
  Future<void> getFamilyDetails(String id) async {
    emit(GetFamilyDetailsLoadingState());
    final f = await repo.getFamilyDetails(id);
    f.fold(
      (l) => emit(GetFamilyDetailsErrorState(l)),
      (r) {
        familiesDetailsResponse = r;
        emit(GetFamilyDetailsSuccessState());
      },
    );
  }

  Future<void> toggleFavoriteFamilies(String id) async {
    emit(ToggleFavoriteFamiliesLoadingState());
    final f = await repo.toggleFavoriteFamilies(id);
    f.fold(
      (l) => emit(ToggleFavoriteFamiliesErrorState(l)),
      (r) {
        showSuccessToastNormal(r.message);
        getFamilyDetails(id);
        emit(ToggleFavoriteFamiliesSuccessState());
      },
    );
  }

  int selectedIndex = 0;
  // int? selectedCategoryId;
  void changeSelectedIndex(int index, int id) {
    selectedIndex = index;
    // selectedCategoryId = id;
    emit(ChangeSelectedIndexState());
  }

  // bool isAvailable = false;
  // void changeAvailable(bool value) {
  //   isAvailable = value;
  //   emit(ChangeAvailableState());
  // }

  StatisticsProviderModel? statisticsProviderModel;
  Future<void> getStatistics() async {
    // isAvailable = UserPreferencesHelper().getUserPreference()?.provider?.family?.isAvailable ?? false;
    emit(GetStatisticsLoadingState());

    final response = await di<Repository>().getStatistics();
    response.fold(
      (l) => emit(GetStatisticsErrorState(l.toString())),
      (r) async {
        statisticsProviderModel = r;
        emit(GetStatisticsSuccessState());
      },
    );
  }

  bool isAvailable = UserPreferencesHelper()
          .getUserPreference()
          ?.provider
          ?.family
          ?.isAvailable ??
      false;
  Future<void> toggleFamily() async {
    emit(SendToggleFamilyLoadingState());

    final response = await di<Repository>().sendFamilyToggle();
    response.fold(
      (l) => emit(SendToggleFamilyErrorState(l.toString())),
      (r) {
        if (r.success == true) {
          isAvailable = !isAvailable;
          di<ProfileCubit>().getProfile();
        }
        emit(SendToggleFamilySuccessState(r.message));
      },
    );
  }
}
