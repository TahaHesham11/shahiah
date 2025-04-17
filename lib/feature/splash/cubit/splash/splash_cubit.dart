import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/custom_drop_list.dart';
import '../../../../core/consts/enums.dart';
import '../../../../core/helpers/di/di.dart';
import '../../../../core/helpers/local/cache_helper.dart';
import '../../../../core/helpers/local/enum_init.dart';
import '../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../core/helpers/permission_handler.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../../../../core/models/cities/cities_model.dart';
import '../../../../core/models/cities/countries_model.dart';
import '../../../../core/models/cities/regions_model.dart';
import '../../../../core/models/pages/settings_response.dart';

part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  final Repository repo;
  SplashCubit(this.repo) : super(InitialSplashState());

  static SplashCubit of(context) => BlocProvider.of(context);

  void init() {
    switchAnimation();
    getSetting();
    clear();
  }

  switchAnimation() {
    Future.delayed(const Duration(milliseconds: 5000), () {
      emit(UpdateState());
      Future.delayed(const Duration(seconds: 1), () => runSplash());
    });
  }

  runSplash() {
    PermissionService.requestNotification();
    PermissionService.requestLocation();
    Future.delayed(const Duration(milliseconds: 500), () async {
      bool isLogged = di<CacheHelper>().getBool(CachingKey.isLogged);

      if (isLogged == true) {
        emit(AuthenticatedState());
      } else {
        emit(UnAuthenticatedState());
      }
    });
  }

  SettingsResponse? settings;
  Future<void> getSetting([SettingsStatus? page]) async {
    emit(GetSettingLoadingState());
    final f = await repo.getSetting(page);
    f.fold(
      (l) => emit(GetSettingErrorState(l.toString())),
      (r) {
        settings = r;
        emit(GetSettingSuccessState());
      },
    );
  }

  ///
  Future<void> getCountries() async {
    emit(GetCountriesLoading());
    countriesList = null;
    final f = await repo.getCountries();
    f.fold(
      (l) => emit(GetCountriesFailed(l)),
      (countriesModel) async {
        countriesList = countriesModel.data;
        countriesNameList = countriesList!
            .map((e) => DropListModel(id: e!.id!, name: e.name!))
            .toList();
        emit(GetCountriesSuccess());
      },
    );
  }

  Future<void> getRegionsByCountryId([int? id]) async {
    emit(GetRegionsLoading());
    selectedRegion = null;
    regionsList = null;
    regionsNameList = null;
    final f = await repo.getRegionsByCountryId(id ?? selectedCountry?.id ?? 1);
    f.fold(
      (l) => emit(GetRegionsFailed(l)),
      (r) async {
        if (r.data == null) {
          emit(GetRegionsFailed('يرجي اختيار دولة اخري'));
        } else {
          regionsList = r.data;
          regionsNameList = regionsList!
              .map((e) => DropListModel(id: e!.id!, name: e.name!))
              .toList();
          emit(GetRegionsSuccess());
        }
      },
    );
  }

  Future<void> getCitiesByRegionId([int? id]) async {
    emit(GetCitiesLoading());
    selectedCity = null;
    citiesList = null;
    citiesNameList = null;
    final response =
        await repo.getCitiesByRegionId(id ?? (selectedRegion!.id ?? 1));
    response.fold(
      (l) => emit(GetCitiesFailed(l)),
      (r) async {
        if (r.data == null) {
          emit(GetCitiesFailed('يرجي اختيار منطقة اخري'));
        } else {
          citiesList = r.data;
          citiesNameList = citiesList!
              .map((e) => DropListModel(id: e!.id!, name: e.name!))
              .toList();
          emit(GetCitiesSuccess());
        }
      },
    );
  }

  Future<void> getDistrictsByCityId([int? id]) async {
    emit(GetDistrictsLoading());
    selectedDistricts = null;
    districtsList = null;
    districtsNameList = null;

    final f = await repo.getDistrictsByCityId(id ?? selectedCity!.id!);
    f.fold(
      (l) => emit(GetDistrictsFailed(l)),
      (r) async {
        if (r.data == null) {
          emit(GetDistrictsFailed('يرجي اختيار مدينة اخري'));
        } else {
          districtsList = r.data;
          districtsNameList = districtsList!
              .map((e) => DropListModel(id: e!.id!, name: e.name!))
              .toList();
          emit(GetDistrictsSuccess());
        }
      },
    );
  }

  // void getCountryIdByName() {
  //   for (var element in countriesList!) {
  //     if (element!.id == selectedCountry?.id) {
  //       countryId = element.id;
  //     }
  //   }
  //   updateDropDown();
  // }
  //
  // void getRegionIdByName() {
  //   for (var element in regionsList!) {
  //     if (element!.id == selectedRegion?.id) {
  //       regionId = element.id;
  //     }
  //   }
  //   updateDropDown();
  // }
  //
  // void getCityIdByName() {
  //   for (var element in citiesList!) {
  //     if (element!.id == selectedCity?.id) {
  //       cityId = element.id;
  //     }
  //   }
  //   updateDropDown();
  // }
  //
  // void getDistrictIdByName() {
  //   for (var element in districtsList!) {
  //     if (element!.id == selectedDistricts?.id) {
  //       districtsId = element.id;
  //     }
  //   }
  //   log('districtsId ===> $districtsId');
  //   log('selectedDistricts ===> $selectedDistricts');
  //   updateDropDown();
  // }

  void updateDropDown() => emit(UpdateDropDownState());

  void selectGender(String value) {
    gender = value;
    updateDropDown();
  }

  bool termsAndConditions = false;

  void selectTermsAndConditions(bool value) {
    termsAndConditions = value;
    updateDropDown();
  }

  String? gender;
  List<String> genderList = ['male'.tr, 'female'.tr];

  DropListModel? selectedCountry;
  DropListModel? selectedRegion;
  DropListModel? selectedCity;
  DropListModel? selectedDistricts;
  // int? countryId;
  // int? regionId;
  // int? cityId;
  // int? districtsId;
  List<DropListModel>? countriesNameList;
  List<DropListModel>? regionsNameList;
  List<DropListModel>? citiesNameList;
  List<DropListModel>? districtsNameList;
  List<CountriesModelData?>? countriesList;
  List<CitiesModelData?>? citiesList;
  List<RegionsModelData?>? regionsList;
  List<CitiesModelData?>? districtsList;

  @override
  Future<void> close() {
    clear();
    return super.close();
  }

  void clear() {
    countriesNameList = null;
    regionsNameList = null;
    citiesNameList = null;
    districtsNameList = null;
    countriesList = null;
    citiesList = null;
    regionsList = null;
    districtsList = null;
    selectedCountry = null;
    selectedRegion = null;
    selectedCity = null;
    selectedDistricts = null;
    // countryId = null;
    // regionId = null;
    // cityId = null;
    // districtsId = null;
    gender = null;
  }
}
