import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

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
      Future.delayed(const Duration(seconds: 1), () {
        runSplash();
      });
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
  Future<void> getSetting() async {
    emit(GetSettingLoadingState());
    final f = await repo.getSetting();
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
    final response = await repo.getCountries();
    response.fold(
      (l) => emit(GetCountriesFailed(l)),
      (countriesModel) async {
        countriesList = countriesModel.data;
        countriesNameList = countriesList!.map((e) => e!.name!).toList();
        emit(GetCountriesSuccess());
      },
    );
  }

  Future<void> getRegionsByCountryId() async {
    emit(GetRegionsLoading());
    selectedRegion = null;
    regionsList = null;
    regionsNameList = null;
    final response = await repo.getRegionsByCountryId(countryId!);
    response.fold(
      (l) => emit(GetRegionsFailed(l)),
      (r) async {
        regionsList = r.data;
        regionsNameList = regionsList!.map((e) => e!.name!).toList();
        emit(GetRegionsSuccess());
      },
    );
  }

  Future<void> getCitiesByRegionId([int? id]) async {
    emit(GetCitiesLoading());
    selectedCity = null;
    citiesList = null;
    citiesNameList = null;
    final response = await repo.getCitiesByRegionId(id ?? regionId!);
    response.fold(
      (l) => emit(GetCitiesFailed(l)),
      (r) async {
        citiesList = r.data;
        citiesNameList = citiesList!.map((e) => e!.name!).toList();
        emit(GetCitiesSuccess());
      },
    );
  }

  Future<void> getDistrictsByCityId() async {
    emit(GetDistrictsLoading());
    selectedDistricts = null;
    districtsList = null;
    districtsNameList = null;
    final response = await repo.getDistrictsByCityId(cityId!);
    response.fold(
      (l) => emit(GetDistrictsFailed(l)),
      (r) async {
        districtsList = r.data;
        districtsNameList = districtsList!.map((e) => e!.name!).toList();
        emit(GetDistrictsSuccess());
      },
    );
  }

  void getCountryIdByName() {
    for (var element in countriesList!) {
      if (element!.name == selectedCountry) {
        countryId = element.id;
      }
    }
    updateDropDown();
  }

  void getRegionIdByName() {
    for (var element in regionsList!) {
      if (element!.name == selectedRegion) {
        regionId = element.id;
      }
    }
    updateDropDown();
  }

  void getCityIdByName() {
    for (var element in citiesList!) {
      if (element!.name == selectedCity) {
        cityId = element.id;
      }
    }
    updateDropDown();
  }

  void getDistrictIdByName() {
    for (var element in districtsList!) {
      if (element!.name == selectedDistricts) {
        districtsId = element.id;
      }
    }
    log('districtsId ===> $districtsId');
    log('selectedDistricts ===> $selectedDistricts');
    updateDropDown();
  }

  void selectGender(String value) {
    gender = value;
    updateDropDown();
  }

  void updateDropDown() => emit(UpdateDropDownState());

  bool termsAndConditions = false;

  void selectTermsAndConditions(bool value) {
    termsAndConditions = value;
    updateDropDown();
  }

  String? gender;
  List<String> genderList = ['male'.tr, 'female'.tr];

  String? selectedCountry;
  String? selectedRegion;
  String? selectedCity;
  String? selectedDistricts;
  int? countryId;
  int? regionId;
  int? cityId;
  int? districtsId;
  List<String>? countriesNameList;
  List<String>? regionsNameList;
  List<String>? citiesNameList;
  List<String>? districtsNameList;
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
    countryId = null;
    regionId = null;
    cityId = null;
    districtsId = null;
    gender = null;
  }
}
