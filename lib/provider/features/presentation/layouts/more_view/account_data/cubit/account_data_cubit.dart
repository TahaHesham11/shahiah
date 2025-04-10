import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shahiah/features/data/models/provider/profile/get_profile_model.dart';
import 'package:shahiah/features/data/models/provider/profile/update_provider_model.dart';

import '../../../../../data/date_source/remote/api/dio_consumer.dart';
import '../../../../../data/repositories/provider_repository.dart';

part 'account_data_state.dart';

class AccountDataCubit extends Cubit<AccountDataState> {
  AccountDataCubit() : super(AccountDataInitial());
  UserRepository userRepository = UserRepository(api: DioConsumer(dio: Dio()));

  static AccountDataCubit get(context) => BlocProvider.of(context);

  final accountDataFormKey = GlobalKey<FormState>();

  final TextEditingController fullName = TextEditingController();
  final TextEditingController describe = TextEditingController();
  final TextEditingController phoneNumber = TextEditingController();
  final TextEditingController date = TextEditingController();
  final TextEditingController emailAddress = TextEditingController();
  final TextEditingController regionController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController districtController = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();
  final TextEditingController familyName = TextEditingController();
  final TextEditingController name = TextEditingController();

  late List idCategory = [];

  void chooseIdCategory(int index) {
    int categoryId = getProfileProviderModel!.data!.family!.categories![index].id!;
    if (idCategory.contains(categoryId)) {
      idCategory.remove(categoryId);
    } else {
      idCategory.add(categoryId);
    }
    emit(ChooseCategoryState());
  }

  GetProfileProviderModel? getProfileProviderModel;

  Future<void> getUserProfile() async {
    emit(ProfileGetUserLoading());
    final response = await userRepository.getUserProfile();
    response.fold(
      (errorMessage) => emit(ProfileGetUserFailed(errMessage: errorMessage)),
      (model) {
        getProfileProviderModel = model;
        fullName.text = getProfileProviderModel!.data!.fullName!;
        phoneNumber.text = getProfileProviderModel!.data!.phone!;
        emailAddress.text = getProfileProviderModel!.data!.email!;
        cityController.text = getProfileProviderModel!.data!.family!.city!.name!;
        regionController.text = getProfileProviderModel!.data!.family!.region!.name!;
        districtController.text = getProfileProviderModel!.data!.family!.district!.name!;
        familyName.text = getProfileProviderModel!.data!.family!.name!;
        date.text = getProfileProviderModel!.data!.createdAt!;
        describe.text = getProfileProviderModel!.data!.family!.description!;
        name.text = getProfileProviderModel!.data!.family!.name!;
        emit(ProfileGetUserSuccess());
      },
    );
  }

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

  final Set<Marker> markers = {};
  Completer<GoogleMapController> controller = Completer<GoogleMapController>();

  void resetCompleter() {
    // إعادة تعيين `Completer` إذا كان مكتملًا
    if (controller.isCompleted) {
      controller = Completer<GoogleMapController>();
    }
  }

  double? currentLatitude;
  double? currentLongitude;

  Position? position;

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

      // إضافة أو تحديث العلامة
      final marker = Marker(
        markerId: const MarkerId('current_location'),
        position: tappedPoint,
      );

      // تحديث مجموعة العلامات بإضافة العلامة الجديدة
      markers.clear(); // حذف العلامات السابقة
      markers.add(marker); // إضافة العلامة الجديدة

      // تحديث الواجهة بعد إضافة العلامة
      emit(MarkersUpdated());

      // التأكد من أن الـ Completer مكتمل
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

  Future<List<File>> pickMultipleImages() async {
    final ImagePicker picker = ImagePicker();
    final List<XFile> pickedFiles = await picker.pickMultiImage();

    return pickedFiles.map((file) => File(file.path)).toList();
  }

  Future<void> replaceGalleryImage(int index) async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      if (gallery.isNotEmpty && index >= 0 && index < gallery.length) {
        gallery[index] = File(pickedFile.path);
        emit(GalleryUpdated()); // تحديث حالة Cubit بعد التعديل
      } else {
        log("❌ خطأ: القائمة فارغة أو المؤشر غير صالح!");
      }
    }
  }

  Future<void> captureImageFromCamera() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      gallery.add(File(pickedFile.path));
      emit(GalleryUpdated()); // تحديث الحالة بعد إضافة صورة جديدة
    }
  }

  File? image;
  bool isPickingImage = false;
  File? businessLicense;

  final picker = ImagePicker();

  Future<void> pickImage() async {
    if (isPickingImage) return;
    isPickingImage = true;

    emit(ImagePickedLoadingState());
    try {
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        image = File(pickedFile.path);
        String fileName = pickedFile.path.split('/').last;
        log(fileName);
        emit(ImagePickedSuccessState());
      } else {
        log('No image selected');
        emit(ImagePickedErrorState());
      }
    } finally {
      isPickingImage = false;
    }
  }

  Future<void> getBusinessLicense() async {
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

  UpdateProviderModel? updateProviderModel;
  Future<void> updateUserProfile() async {
    emit(ProfileUpdateUserLoading());

    final response = await userRepository.updateProfile(
      fullName: fullName.text.isEmpty ? getProfileProviderModel!.data!.fullName! : fullName.text,
      email: emailAddress.text.isEmpty ? getProfileProviderModel!.data!.email! : emailAddress.text,
      phone: phoneNumber.text.isEmpty ? getProfileProviderModel!.data!.phone! : phoneNumber.text,
      name: name.text.isEmpty ? getProfileProviderModel!.data!.family!.name! : name.text,
      description: describe.text.isEmpty ? getProfileProviderModel!.data!.family!.description! : describe.text,
      regionId: 1,
      cityId: 23696,
      image: image,
      license: businessLicense,
      gallery: gallery,
      latitude:
          currentLatitude == null ? getProfileProviderModel!.data!.family!.location!.latitude! : currentLatitude ?? 0.0,
      longitude:
          currentLatitude == null ? getProfileProviderModel!.data!.family!.location!.latitude! : currentLatitude ?? 0.0,
      categories:
          selectCategory ?? getProfileProviderModel?.data?.family?.categories?.map((cat) => cat.id!).toList() ?? [],
    );
    response.fold(
      (errorMessage) => emit(ProfileUpdateUserFailed(errMessage: errorMessage)),
      (model) {
        emit(ProfileUpdateUserSuccess());
      },
    );
  }

  List<int>? selectCategory = [];
  void selectCategories(int index) {
    final categoryId = getProfileProviderModel!.data!.family!.categories![index].id!;

    // Initialize selectCategory if null
    selectCategory ??= getProfileProviderModel!.data!.family!.categories!.map((cat) => cat.id!).toList();

    if (selectCategory!.contains(categoryId)) {
      // إذا كانت الفئة محددة بالفعل، قم بإزالتها
      selectCategory!.remove(categoryId);
    } else {
      // إذا لم تكن الفئة محددة، قم بإضافتها
      selectCategory!.add(categoryId);
    }
    emit(SelectCategoryState());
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
}
