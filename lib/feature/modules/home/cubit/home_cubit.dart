import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/alert_message.dart';
import '../../../../common/custom_drop_list.dart';
import '../../../../core/helpers/di/di.dart';
import '../../../../core/helpers/local/user_preferences/user_preferences_helper.dart';
import '../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../core/models/cities/city_model.dart';
import '../../../../core/models/home/families_details_model.dart';
import '../../../../core/models/home/families_model.dart';
import '../../../../core/models/home/products_model.dart';
import '../../../../core/models/home/slider_res.dart';
import '../../../../core/models/home/statistics_model.dart';
import '../../../../core/models/provider/category_provider_model.dart';
import '../../more/more_imports.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final Repository repo;

  HomeCubit(this.repo) : super(HomeInitial());

  static HomeCubit of(context) => BlocProvider.of(context);

  Future<void> init() async {
    await getHomeSlider();
    await getHomeFamilies();
    await getHomeProducts();
    await getCategories();
  }

  Future<void> confirmFilter(
      {String? cityId, String? regionId, String? categoryId}) async {
    await getHomeFamilies(
        cityId: cityId, regionId: regionId, categoryId: categoryId);
    await getHomeProducts(region: regionId, category: categoryId, city: cityId);
  }

  int currentIndex = 0;
  SliderResponse? sliderResponse;
  void changeIndex(int index) {
    currentIndex = index;
    emit(UpdateSelected());
  }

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

  final TextEditingController familySearchController = TextEditingController();

  FamiliesResponse? familiesResponse;
  List<FamiliesData> filteredFamilies = [];
  List<FamiliesData> filteredFamily = [];

  Future<void> getHomeFamilies(
      {String? name,
      String? regionId,
      String? cityId,
      String? categoryId}) async {
    emit(GetFamiliesLoadingState());
    final f = await repo.getHomeFamilies(
        name: name, regionId: regionId, cityId: cityId, categoryId: categoryId);
    f.fold(
      (l) => emit(GetFamiliesErrorState(l)),
      (r) {
        familiesResponse = r;
        filteredFamilies = r.data?.data ?? [];
        filteredFamily = r.data?.data ?? [];
        emit(GetFamiliesSuccessState());
      },
    );
  }

  void filterFamilies(String query) {
    if (query.isEmpty) {
      filteredFamilies = familiesResponse?.data?.data ?? [];
    } else {
      filteredFamilies = (familiesResponse?.data?.data ?? [])
          .where((family) =>
              family.name!.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    emit(GetFamiliesSuccessState()); // Trigger a UI update
  }

  // int? categoryId;
  // List<CategoriesData> categoryList = [];
  // CategoriesResponse? categoriesResponse;
  // Future<void> getHomeCategories() async {
  //   emit(GetCategoriesLoadingState());
  //   final f = await repo.getHomeCategories();
  //   f.fold(
  //     (l) => emit(GetCategoriesErrorState(l)),
  //     (r) {
  //       categoriesResponse = r;
  //       categoryList = categoriesResponse!.data!.data!;
  //       emit(GetCategoriesSuccessState());
  //     },
  //   );
  // }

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

  TextEditingController searchController = TextEditingController();
  List<ProductsData> productList = [];
  List<ProductsData> filterProductList = [];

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
        productList = productsResponse!.data!.data!;
        filterProductList = productsResponse!.data!.data!;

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
          emit(SendToggleFamilySuccessState(r.message));
        } else {
          emit(SendToggleFamilyErrorState("Failed to toggle"));
        }
      },
    );
  }

  List<DropListModel>? CategoriesNameList;

  CategoryProviderModel? categoriesList;

  CityModel? selectedCategory;
  int? selectCategoryId;

  Future<void> getCategories() async {
    emit(GetCategoriesLoading());
    categoriesList = null;
    final f = await repo.getGlobalCategories();
    f.fold(
      (l) => emit(GetCategoriesFailed(l)),
      (r) async {
        categoriesList = r;
        CategoriesNameList = categoriesList!.data!
            .map((e) => DropListModel(id: e.id!, name: e.name!))
            .toList();

        emit(GetCategoriesSuccess());
      },
    );
  }

  int? selectedCityId;
  int? selectedRegionId;

  void updateRegionId(int id) {
    selectedRegionId = id;
    emit(UpdateSelected());
  }

  void updateCityId(int id) {
    selectedCityId = id;
    emit(UpdateSelected());
  }
}
