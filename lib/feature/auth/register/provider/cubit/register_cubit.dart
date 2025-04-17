import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';

import '../../../../../core/helpers/di/di.dart';
import '../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../core/models/provider/auth/register_provider_model.dart';
import '../../../../../core/models/provider/category_provider_model.dart';
import '../../../provider_auth/verification/verification_view.dart';

part 'register_state.dart';

class FamilyRegisterCubit extends Cubit<FamilyRegisterState> {
  FamilyRegisterCubit() : super(RegisterInitial());
  @override
  Future<void> close() {
    print('FamilyRegisterCubit closed');
    return super.close();
  }

  Future<void> initData() async {
    try {
      await getCategories();
      // await getRegion();
      // await getCity();
      // await getDistrict();
    } catch (e) {
      if (!isClosed) emit(FamilyRegisterErrorState());
    }
  }

  static FamilyRegisterCubit of(context) => BlocProvider.of(context);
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
    bool isValidEmail =
        RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
            .hasMatch(value);

    if (!isValidEmail) {
      return 'Please enter a valid email address'.tr;
    }

    return null;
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

  int? regionId;
  int? cityId;
  int? districtId;
  RegisterProviderModel? registerProviderModel;
  Future<void> register(context) async {
    emit(ProviderRegisterLoading());

    final response = await di<Repository>().registerProvider(
      fullName: fullName.text,
      email: emailAddress.text,
      phone: phoneNumber.text,
      password: password.text,
      passwordConfirmation: confirmPassword.text,
      name: name.text,
      description: description.text,
      regionId: regionId!,
      cityId: cityId!,
      districtId: districtId!,
      image: image!,
      license: businessLicense,
      gallery: gallery,
      longitude: currentLongitude!,
      latitude: currentLatitude!,
      categories: selectCategory!,
    );

    response.fold(
      (l) => emit(ProviderRegisterFailed(error: l)),
      (r) async {
        registerProviderModel = r;
        emit(ProviderRegisterSuccess());

        NamedNavigatorImpl.push(VerificationView(phone: phoneNumber.text));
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

    final response = await di<Repository>().getGlobalCategories();
    response.fold(
      (l) => emit(GetCategoriesErrorState()),
      (r) async {
        categoryProviderModel = r;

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
      gallery = images
          .map((image) => File(image.path))
          .where((file) => isValidImage(file))
          .toList();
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

  Future<void> imagePicker() async {
    if (isPickingImage) return;
    isPickingImage = true;

    emit(ImagePickedLoadingState());
    try {
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        image = File(pickedFile.path);
        String fileName = pickedFile.path.split('/').last;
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

  Future<void> getBusinessLicense(
      TextEditingController businessLicenseController) async {
    if (isPickingImage) return; // نفس المنطق هنا
    isPickingImage = true;

    emit(BusinessImagePickedLoadingState());
    try {
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        businessLicense = File(pickedFile.path);
        String fileName = pickedFile.path.split('/').last;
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

  // List<RegionData> regions = [];
  // List<RegionData> allCities = [];
  // List<RegionData> allDistricts = [];
  // List<RegionData> filteredCities = [];
  // List<RegionData> filteredDistricts = [];
  // RegionData? selectedRegion;
  // RegionData? selectedCity;
  // RegionData? selectedDistrict;
  //
  // Future<void> getRegion() async {
  //   if (isClosed) return;
  //   emit(GetRegionLoadingState());
  //
  //   try {
  //     final response = await di<Repository>().getRegion();
  //     if (isClosed) return;
  //
  //     response.fold(
  //       (failure) {
  //         regions = [];
  //         if (!isClosed) emit(GetRegionErrorState());
  //       },
  //       (success) {
  //         regions = success.data ?? [];
  //         if (!isClosed) emit(GetRegionSuccessState());
  //       },
  //     );
  //   } catch (e) {
  //     regions = [];
  //     if (!isClosed) emit(GetRegionErrorState());
  //   }
  // }
  //
  // Future<void> getCity() async {
  //   if (isClosed) return;
  //   emit(GetCityLoadingState());
  //
  //   final response = await di<Repository>().getCity();
  //   if (isClosed) return;
  //
  //   response.fold(
  //     (l) {
  //       if (!isClosed) emit(GetCityErrorState());
  //     },
  //     (r) async {
  //       allCities = r.data!;
  //       if (!isClosed) emit(GetCitySuccessState());
  //     },
  //   );
  // }
  //
  // Future<void> getDistrict() async {
  //   if (isClosed) return;
  //   emit(GetDistrictLoadingState());
  //
  //   final response = await di<Repository>().getDistrict();
  //   if (isClosed) return;
  //   response.fold(
  //     (l) {
  //       if (!isClosed) emit(GetDistrictErrorState());
  //     },
  //     (r) async {
  //       allDistricts = r.data!;
  //       if (!isClosed) emit(GetDistrictSuccessState());
  //     },
  //   );
  // }
  //
  // void filterCitiesByRegion(RegionData region) {
  //   selectedRegion = region;
  //   filteredCities =
  //       allCities.where((city) => city.name == region.name).toList();
  //   selectedCity = null;
  //   filteredDistricts = [];
  //   emit(GetCitySuccessState());
  // }
  //
  // void filterDistrictsByCity(RegionData city) {
  //   selectedCity = city;
  //   filteredDistricts =
  //       allDistricts.where((district) => district.id == city.id).toList();
  //   selectedDistrict = null;
  //   emit(GetDistrictSuccessState());
  // }
}
