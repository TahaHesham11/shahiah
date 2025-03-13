import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/alert_message.dart';
import '../../../../core/helpers/di/di.dart';
import '../../../../core/helpers/local/cache_helper.dart';
import '../../../../core/helpers/local/enum_init.dart';
import '../../../../core/helpers/local/user_preferences/user_preferences_helper.dart';
import '../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../../../../core/models/cities/cities_model.dart';
import '../../../../core/models/cities/countries_model.dart';
import '../../../../core/models/cities/regions_model.dart';
import '../../../../core/models/user_response/login_response.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final Repository repo;

  SignUpCubit(this.repo) : super(InitialSignUpState());

  static SignUpCubit of(context) => BlocProvider.of(context);

  final formKey = GlobalKey<FormState>();
  TextEditingController fullNameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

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

  Future<void> register() async {
    log('regionId ===> $regionId');
    log('cityId ===> $cityId');
    log('districtsId ===> $districtsId');
    log('gender ===> $gender');
    emit(LoadingSignUpState());
    final f = await repo.register(
      fullName: fullNameController.text.trim(),
      email: emailController.text.trim(),
      phone: phoneController.text.trim(),
      password: confirmPasswordController.text.trim(),
      confirmPassword: confirmPasswordController.text.trim(),
      regionId: regionId.toString(),
      cityId: cityId.toString(),
      districtId: districtsId!.toString(),
      gender: gender!,
    );
    f.fold(
      (l) => emit(ErrorSignUpState(message: l.toString())),
      (r) {
        di<CacheHelper>().put(CachingKey.isLogged, true);
        LoginResponse response = r;
        di<CacheHelper>().put(CachingKey.token, response.data!.token);
        UserPreferencesHelper().saveUserPreference(userData: response.data!);
        emit(SuccessSignUpState());
      },
    );
  }

  Future<void> validateAndRegister() async {
    if (formKey.currentState!.validate()) {
      if (selectedCountry == null) {
        showErrorToast('please_select_country'.tr);
        return;
      }
      if (selectedRegion == null) {
        showErrorToast('please_select_region'.tr);
        return;
      }
      if (selectedCity == null) {
        showErrorToast('please_select_city'.tr);
        return;
      }
      if (passwordController.value.text.trim() != confirmPasswordController.value.text.trim()) {
        showErrorToast('same_password'.tr);
        return;
      }
      if (!termsAndConditions) {
        showErrorToast('accept_terms_and_conditions'.tr);
        return;
      }
      await register();
    }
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

  Future<void> getCitiesByRegionId() async {
    emit(GetCitiesLoading());
    selectedCity = null;
    citiesList = null;
    citiesNameList = null;
    final response = await repo.getCitiesByRegionId(regionId!);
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

  @override
  Future<void> close() {
    fullNameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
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
    return super.close();
  }

  bool termsAndConditions = false;
  void selectTermsAndConditions(bool value) {
    termsAndConditions = value;
    updateDropDown();
  }
}
