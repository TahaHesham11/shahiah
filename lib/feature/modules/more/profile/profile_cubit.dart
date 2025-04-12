part of '../more_imports.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final Repository repo;

  ProfileCubit(this.repo) : super(InitialProfileState());

  static ProfileCubit of(context) => BlocProvider.of(context);

  final formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  Future<void> getProfile() async {
    if (di<CacheHelper>().get(CachingKey.userType) == UserType.user.name) {
      await _getUserProfile();
    } else {
      await _getProviderProfile();
    }
  }

  UserData? _profileData;
  UserData? get profileData => _profileData ?? UserPreferencesHelper().getUserPreference()?.user;
  Future<void> _getUserProfile() async {
    emit(LoadingProfileState());
    final f = await repo.getUserProfile();
    f.fold(
      (l) => emit(ErrorProfileState(l.toString())),
      (r) {
        _profileData = r;
        emit(SuccessProfileState());
      },
    );
  }

  ProviderData? _providerData;
  ProviderData? get providerData => _providerData ?? UserPreferencesHelper().getUserPreference()?.provider;
  Future<void> _getProviderProfile() async {
    emit(LoadingProfileState());
    final response = await repo.getProviderProfile();
    response.fold(
      (l) => emit(ErrorProfileState(l.toString())),
      (r) {
        _providerData = r;
        emit(SuccessProfileState());
      },
    );
  }

  Future<void> editProfile() async {
    emit(LoadingUpdateProfileState());
    final f = await repo.editProfile(
      fullName: nameController.text.trim(),
      phone: phoneController.text,
      cityId: '${selectedCity?.id}',
      email: emailController.text,
      gender: 'ذكر',
      countryId: '1',
      regionId: '${selectedRegion!.id!}',
      districtId: '${selectedDistricts!.id!}',
    );
    f.fold(
      (l) => emit(ErrorUpdateProfileState()),
      (r) {
        // _profileData = r;
        NamedNavigatorImpl.pop();
        showSuccessToastNormal('Profile updated successfully'.tr);
        emit(SuccessUpdateProfileState());
      },
    );
  }

  Future<void> logout() async {
    emit(LoadingLogoutState());
    final f = await repo.logout();
    f.fold(
      (l) => emit(ErrorLogoutState()),
      (r) async {
        UserPreferencesHelper().logout();
        String currentLang = await allTranslations.getPreferredLanguage();
        changeLanguage(currentLang);
        emit(SuccessLogoutState());
      },
    );
  }

  Future<void> deleteAccount() async {
    emit(LoadingDeleteAccountState());
    final f = await repo.deleteAccount();
    f.fold(
      (l) => emit(ErrorDeleteAccountState()),
      (r) => emit(SuccessDeleteAccountState(r.message.toString())),
    );
  }

  DropListModel? selectedRegion;
  DropListModel? selectedCity;
  DropListModel? selectedDistricts;
  int? regionId;
  int? cityId;
  int? districtsId;
  List<DropListModel>? regionsNameList;
  List<DropListModel>? citiesNameList;
  List<DropListModel>? districtsNameList;
  List<CitiesModelData?>? citiesList;
  List<RegionsModelData?>? regionsList;
  List<CitiesModelData?>? districtsList;

  String? gender;
  List<String> genderList = ['male'.tr, 'female'.tr];
  void selectGender(String value) {
    gender = value;
    updateDropDown();
  }

  Future<void> getRegionsByCountryId() async {
    emit(ProfileGetRegionsLoading());
    selectedRegion = null;
    regionsList = null;
    regionsNameList = null;
    final f = await repo.getRegionsByCountryId(1);
    f.fold(
      (l) => emit(ProfileGetRegionsFailed(l)),
      (r) async {
        regionsList = r.data;
        regionsNameList = regionsList!.map((e) => DropListModel(id: e!.id!, name: e.name!, value: e.id)).toList();
        emit(ProfileGetRegionsSuccess());
      },
    );
  }

  Future<void> getCitiesByRegionId([int? id]) async {
    emit(ProfileGetCitiesLoading());
    selectedCity = null;
    citiesList = null;
    citiesNameList = null;
    final response = await repo.getCitiesByRegionId(id ?? (regionId ?? 1));
    response.fold(
      (l) => emit(ProfileGetCitiesFailed(l)),
      (r) async {
        citiesList = r.data;
        citiesNameList = citiesList!.map((e) => DropListModel(id: e!.id!, name: e.name!, value: e.id)).toList();
        emit(ProfileGetCitiesSuccess());
      },
    );
  }

  Future<void> getDistrictsByCityId([int? id]) async {
    emit(ProfileGetDistrictsLoading());
    selectedDistricts = null;
    districtsList = null;
    districtsNameList = null;
    final f = await repo.getDistrictsByCityId(id ?? cityId!);
    f.fold(
      (l) => emit(ProfileGetDistrictsFailed(l)),
      (r) async {
        districtsList = r.data;
        districtsNameList = districtsList!.map((e) => DropListModel(id: e!.id!, name: e.name!, value: e.id)).toList();
        emit(ProfileGetDistrictsSuccess());
      },
    );
  }

  void getRegionIdByName() {
    for (var element in regionsList!) {
      if (element!.id == selectedRegion?.id) {
        regionId = element.id;
      }
    }
    updateDropDown();
  }

  void getCityIdByName() {
    for (var element in citiesList!) {
      if (element!.id == selectedCity?.id) {
        cityId = element.id;
      }
    }
    updateDropDown();
  }

  void getDistrictIdByName() {
    for (var element in districtsList!) {
      if (element!.id == selectedDistricts?.id) {
        districtsId = element.id;
      }
    }
    log('districtsId ===> $districtsId');
    log('selectedDistricts ===> $selectedDistricts');
    updateDropDown();
  }

  void updateDropDown() => emit(ProfileUpdateDropDownState());

  ///

  bool isSwitch = false;
  void changeSwitch(bool value) {
    isSwitch = value;
    emit(ChangeSwitch());
  }

  ///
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
    int categoryId = providerData!.family!.categories![index].id!;
    if (idCategory.contains(categoryId)) {
      idCategory.remove(categoryId);
    } else {
      idCategory.add(categoryId);
    }
    emit(ChooseCategoryState());
  }

  // Future<void> getMyCurrentLocation() async {
  //   try {
  //     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  //     if (!serviceEnabled) {
  //       throw Exception('Location services are disabled.');
  //     }
  //
  //     LocationPermission permission = await Geolocator.checkPermission();
  //     if (permission == LocationPermission.denied) {
  //       permission = await Geolocator.requestPermission();
  //       if (permission == LocationPermission.denied) {
  //         throw Exception('Location permission denied.');
  //       }
  //     }
  //
  //     if (permission == LocationPermission.deniedForever) {
  //       throw Exception('Location permission permanently denied.');
  //     }
  //
  //     Position currentPosition = await Geolocator.getCurrentPosition();
  //     position = currentPosition;
  //     currentLatitude = position!.latitude;
  //     currentLongitude = position!.longitude;
  //
  //     addMarkerAtCurrentLocation();
  //     emit(GetLocation());
  //   } catch (e) {
  //     log('Error getting location: $e');
  //   }
  // }

  final Set<Marker> markers = {};
  Completer<GoogleMapController> controller = Completer<GoogleMapController>();

  // void resetCompleter() {
  //   if (controller.isCompleted) {
  //     controller = Completer<GoogleMapController>();
  //   }
  // }

  LatLng? latLng;
  Position? position;

  void addMarkerAtCurrentLocation() {
    if (position != null) {
      final marker = Marker(
        markerId: const MarkerId('current_location'),
        position: LatLng(position!.latitude, position!.longitude),
        infoWindow: const InfoWindow(title: 'موقعي الحالي'),
      );
      markers.clear();
      markers.add(marker);
      emit(MarkersUpdated());
    }
  }

  void onMapTapped(LatLng tappedPoint) async {
    try {
      latLng = tappedPoint;
      final marker = Marker(markerId: const MarkerId('current_location'), position: tappedPoint);
      markers.clear();
      markers.add(marker);
      emit(MarkersUpdated());
      if (controller.isCompleted) {
        final GoogleMapController mapController = await controller.future;
        await mapController.animateCamera(CameraUpdate.newLatLng(latLng!));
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
        emit(GalleryUpdated());
      } else {
        log('❌ خطأ: القائمة فارغة أو المؤشر غير صالح!');
      }
    }
  }

  Future<void> captureImageFromCamera() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      gallery.add(File(pickedFile.path));
      emit(GalleryUpdated());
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
    if (isPickingImage) return;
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

    final response = await di<UserRepository>().updateProviderProfile(
      fullName: fullName.text,
      email: emailAddress.text,
      phone: phoneNumber.text,
      name: name.text,
      description: describe.text,

      /// todo: TAHA do this fucken shit
      regionId: 1,
      cityId: 23696,
      image: image,
      license: businessLicense,
      gallery: gallery,
      latitude: latLng?.latitude ?? providerData!.family!.location!.latitude!,
      longitude: latLng?.longitude ?? providerData!.family!.location!.latitude!,
      categories: selectCategory ?? providerData?.family?.categories?.map((cat) => cat.id!).toList() ?? [],
    );
    response.fold(
      (l) => emit(ProfileUpdateUserFailed(l.toString())),
      (r) => emit(ProfileUpdateUserSuccess(r.message!)),
    );
  }

  /// todo: not used and this flow not complete
  List<int>? selectCategory = [];
  void selectCategories(int index) {
    final categoryId = providerData!.family!.categories![index].id!;

    selectCategory ??= providerData!.family!.categories!.map((cat) => cat.id!).toList();

    if (selectCategory!.contains(categoryId)) {
      selectCategory!.remove(categoryId);
    } else {
      selectCategory!.add(categoryId);
    }
    emit(SelectCategoryState());
  }

  bool isEdit = false;
  void isEditSwitch() {
    isEdit = !isEdit;
    emit(ProfileEditSwitchState());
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
