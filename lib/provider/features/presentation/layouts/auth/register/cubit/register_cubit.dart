import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:shahiah/core/core_nav.dart';
import 'package:shahiah/features/data/date_source/remote/api/dio_consumer.dart';
import 'package:shahiah/features/data/models/provider/auth/register_provider_model.dart';
import 'package:shahiah/features/data/models/provider/global/category_provider_model.dart';
import 'package:shahiah/features/data/models/provider/global/get_city_provider_model.dart';
import 'package:shahiah/features/data/models/provider/global/get_district_provider_model.dart';
import 'package:shahiah/features/data/repositories/provider_repository.dart';
import 'package:shahiah/features/presentation/layouts/auth/verification/verification_view.dart';
import 'package:shahiah/translation/all_translation.dart';

import '../../../../../data/models/provider/global/get_regions_provider_model.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(RegisterInitial());
  UserRepository userRepository = UserRepository(api: DioConsumer(dio: Dio()));

  static RegisterCubit get(context) => BlocProvider.of(context);
  String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your mobile number'.tr;
    } else if (!RegExp(r'^\d{9}$').hasMatch(value)) {
      return 'Mobile number must be exactly 9 digits'.tr;
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email address'.tr;
    }
    bool isValidEmail = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(value);

    if (!isValidEmail) {
      return 'Please enter a valid email address'.tr;
    }

    return null; // ✅ التحقق ناجح
  }

  final TextEditingController fullName = TextEditingController();
  final TextEditingController phoneNumber = TextEditingController();
  final TextEditingController emailAddress = TextEditingController();
  final TextEditingController name = TextEditingController();
  final TextEditingController description = TextEditingController();
  final TextEditingController regionController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController districtController = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();
  final businessLicenseController = TextEditingController();
  final imageController = TextEditingController();

  bool checkBox = false;
  void changeCheckBox() {
    checkBox = !checkBox;
    emit(ChangeCheckBox());
  }

  bool isPassword = true;
  void chanePassword() {
    isPassword = !isPassword;
    emit(ChangePassword());
  }

  bool confirmIsPassword = true;
  void confirmChanePassword() {
    confirmIsPassword = !confirmIsPassword;
    emit(ChangeConfirmPassword());
  }

  RegisterProviderModel? registerProviderModel;
  Future<void> register(context) async {
    emit(ProviderRegisterLoading());

    final response = await userRepository.register(
      fullName: fullName.text,
      email: emailAddress.text,
      phone: phoneNumber.text,
      password: password.text,
      passwordConfirmation: confirmPassword.text,
      name: name.text,
      description: description.text,
      regionId: selectedRegion!.id!,
      cityId: selectedCity!.id!,
      districtId: selectedDistrict!.id!,
      image: image!,
      license: businessLicense,
      gallery: gallery,
      longitude: currentLongitude!,
      latitude: currentLatitude!,
      categories: selectCategory!,
    );

    response.fold(
      (errorMessage) => emit(ProviderRegisterFailed(errMessage: errorMessage)),
      (signInModel) async {
        registerProviderModel = signInModel;
        emit(ProviderRegisterSuccess());

        CoreNav.push(VerificationView(
          phone: phoneNumber.text,
        ));
      },
    );
  }

  List<int>? selectCategory = [];
  void selectCategories(int index) {
    final categoryId = categoryProviderModel!.data![index].id!;
    if (selectCategory!.contains(categoryId)) {
      selectCategory!.remove(categoryId);
    } else {
      selectCategory!.add(categoryId);
    }
    emit(SelectCategoryState());
  }

  CategoryProviderModel? categoryProviderModel;
  Future<void> getCategories() async {
    emit(GetCategoriesLoadingState());

    final response = await userRepository.getCategories();
    response.fold(
      (errorMessage) => emit(GetCategoriesErrorState()),
      (signInModel) async {
        categoryProviderModel = signInModel;

        emit(GetCategoriesSuccessState());
      },
    );
  }

  void removeGallery(int index) {
    gallery.removeAt(index);
    emit(RemoveGalleryState());
  }

  List<File> gallery = [];
  bool isValidImage(File file) {
    final allowedExtensions = ['jpg', 'jpeg', 'png', 'webp'];
    final extension = file.path.split('.').last.toLowerCase();
    return allowedExtensions.contains(extension);
  }

  Future<void> selectGalleryImages() async {
    final images = await ImagePicker().pickMultiImage();
    if (images.isNotEmpty) {
      gallery = images.map((image) => File(image.path)).where((file) => isValidImage(file)).toList();
      emit(GalleryUpdatedState());
    }
  }

  Future<File> convertToJpg(File file) async {
    final bytes = await file.readAsBytes();
    final image = img.decodeImage(bytes);

    if (image == null) return file;

    final jpgBytes = img.encodeJpg(image);
    final newPath = file.path.replaceAll(RegExp(r'\.(png|webp|jpeg)$'), '.jpg');
    final newFile = File(newPath);
    await newFile.writeAsBytes(jpgBytes);
    return newFile;
  }

  Future<void> processGalleryImages() async {
    gallery = await Future.wait(gallery.map((file) => convertToJpg(file)));
  }

  File? image;
  bool isPickingImage = false;
  File? businessLicense;

  final picker = ImagePicker();

  Future<void> imagePicker(TextEditingController imageController) async {
    if (isPickingImage) return;
    isPickingImage = true;

    emit(ImagePickedLoadingState());
    try {
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        image = File(pickedFile.path);
        String fileName = pickedFile.path.split('/').last;
        imageController.text = fileName;
        log(fileName.toString());
        emit(ImagePickedSuccessState());
      } else {
        log('No image selected');
        emit(ImagePickedErrorState());
      }
    } finally {
      isPickingImage = false;
    }
  }

  Future<void> getBusinessLicense(TextEditingController businessLicenseController) async {
    if (isPickingImage) return; // نفس المنطق هنا
    isPickingImage = true;

    emit(BusinessImagePickedLoadingState());
    try {
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        businessLicense = File(pickedFile.path);
        String fileName = pickedFile.path.split('/').last;
        businessLicenseController.text = fileName;
        log(fileName);
        emit(BusinessImagePickedSuccessState());
      } else {
        log('No image selected');
        emit(BusinessImagePickedErrorState());
      }
    } finally {
      isPickingImage = false;
    }
  }

  final Set<Marker> markers = {};
  Completer<GoogleMapController> controller = Completer<GoogleMapController>();

  void resetCompleter() {
    if (controller.isCompleted) {
      controller = Completer<GoogleMapController>();
    }
  }

  double? currentLatitude;
  double? currentLongitude;

  Position? position;

  Future<void> getMyCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception('Location services are disabled.');
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception('Location permission denied.');
        }
      }

      if (permission == LocationPermission.deniedForever) {
        throw Exception('Location permission permanently denied.');
      }

      // الحصول على الموقع
      Position currentPosition = await Geolocator.getCurrentPosition();
      position = currentPosition;
      currentLatitude = position!.latitude;
      currentLongitude = position!.longitude;

      addMarkerAtCurrentLocation();
      emit(GetLocation());
    } catch (e) {
      log('Error getting location: $e');
    }
  }

  void addMarkerAtCurrentLocation() {
    if (position != null) {
      final marker = Marker(
        markerId: const MarkerId('current_location'),
        position: LatLng(position!.latitude, position!.longitude),
        infoWindow: const InfoWindow(title: 'موقعي الحالي'),
      );

      markers.clear(); // حذف العلامات السابقة
      markers.add(marker); // إضافة العلامة الجديدة
      emit(MarkersUpdated()); // تحديث الواجهة
    }
  }

  void onMapTapped(LatLng tappedPoint) async {
    try {
      // تحديث الإحداثيات في المتغيرات
      currentLatitude = tappedPoint.latitude;
      currentLongitude = tappedPoint.longitude;

      // الحصول على العنوان
      // List<Placemark> placemarks = await placemarkFromCoordinates(tappedPoint.latitude, tappedPoint.longitude);

      final marker = Marker(
        markerId: const MarkerId('current_location'),
        position: tappedPoint,
        // infoWindow: InfoWindow(title: locationController.text),
      );

      markers.clear();
      markers.add(marker);

      emit(MarkersUpdated());

      if (controller.isCompleted) {
        final GoogleMapController mapController = await controller.future;
        await mapController.animateCamera(
          CameraUpdate.newLatLng(
            LatLng(currentLatitude!, currentLongitude!),
          ),
        );
      }
    } catch (e) {
      log('Error getting address or updating map: $e');
    }
  }

  List<RegionData> regions = [];
  List<CityData> allCities = [];
  List<DistrictData> allDistricts = [];
  List<CityData> filteredCities = [];
  List<DistrictData> filteredDistricts = [];
  RegionData? selectedRegion;
  CityData? selectedCity;
  DistrictData? selectedDistrict;

  Future<void> getRegion() async {
    emit(GetRegionLoadingState());

    final response = await userRepository.getRegion();
    response.fold(
      (errorMessage) => emit(GetRegionErrorState()),
      (signInModel) async {
        regions = signInModel.data!;
        emit(GetRegionSuccessState());
      },
    );
  }

  Future<void> getCity() async {
    emit(GetCityLoadingState());

    final response = await userRepository.getCity();
    response.fold(
      (errorMessage) => emit(GetCityErrorState()),
      (signInModel) async {
        allCities = signInModel.data!;
        emit(GetCitySuccessState());
      },
    );
  }

  Future<void> getDistrict() async {
    emit(GetDistrictLoadingState());

    final response = await userRepository.getDistrict();
    response.fold(
      (errorMessage) => emit(GetDistrictErrorState()),
      (signInModel) async {
        allDistricts = signInModel.data!;
        emit(GetDistrictSuccessState());
      },
    );
  }

  void filterCitiesByRegion(RegionData region) {
    selectedRegion = region;
    filteredCities = allCities.where((city) => city.region == region.name).toList();
    selectedCity = null;
    filteredDistricts = [];
    emit(GetCitySuccessState());
  }

  void filterDistrictsByCity(CityData city) {
    selectedCity = city;
    filteredDistricts = allDistricts.where((district) => district.city == city.name).toList();
    selectedDistrict = null;
    emit(GetDistrictSuccessState());
  }
}
