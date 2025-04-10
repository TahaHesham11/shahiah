import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shahiah/features/data/models/provider/meals/delete_one_meals_provider_model.dart';
import 'package:shahiah/features/data/models/provider/meals/get_all_meals_provider_model.dart';
import 'package:shahiah/features/data/models/provider/meals/show_one_meal_provider_model.dart';

import '../../../../../data/date_source/remote/api/dio_consumer.dart';
import '../../../../../data/models/provider/meals/add_meals_provider_model.dart';
import '../../../../../data/models/provider/meals/get_category_provider_model.dart';
import '../../../../../data/repositories/provider_repository.dart';

part 'product_management_state.dart';

class ProductManagementCubit extends Cubit<ProductManagementState> {
  ProductManagementCubit() : super(ProductManagementInitial());
  UserRepository userRepository = UserRepository(api: DioConsumer(dio: Dio()));

  static ProductManagementCubit get(context) => BlocProvider.of(context);

  final TextEditingController searchController = TextEditingController();
  String? searchName = '';

  List<String> list = ['محمر, مندي ,مشويات'];

  GetAllMealsProviderModel? getAllMealsProviderModel;
  Future<void> getAllMeals({String? name, int? categoryId}) async {
    emit(GetAllMealsLoading());

    final response = await userRepository.getAllMeals(name: name, categoryId: categoryId);
    response.fold(
      (errorMessage) => emit(GetAllMealsFailed(errMessage: errorMessage)),
      (signInModel) async {
        getAllMealsProviderModel = signInModel;

        emit(GetAllMealsSuccess());
      },
    );
  }

  DeleteOneMealsProviderModel? deleteOneMealsProviderModel;
  Future<void> deleteOneMeals({required int id}) async {
    emit(DeleteOneMealsLoading());

    final response = await userRepository.deleteOneMeals(id: id);
    response.fold(
      (errorMessage) => emit(DeleteOneMealsFailed(errMessage: errorMessage)),
      (signInModel) async {
        deleteOneMealsProviderModel = signInModel;

        getAllMeals();
        emit(DeleteOneMealsSuccess());
      },
    );
  }

  GetCategoryProviderModel? getCategoryProviderModel;
  Future<void> getCategory() async {
    emit(GetCategoryLoading());

    final response = await userRepository.getCategory();
    response.fold(
      (errorMessage) => emit(GetCategoryFailed(errMessage: errorMessage)),
      (signInModel) async {
        getCategoryProviderModel = signInModel;

        emit(GetCategorySuccess());
      },
    );
  }

  int? selectedCategoryId;
  void selectCategory(int? categoryId) {
    selectedCategoryId = categoryId;
    emit(CategorySelectedState()); // أضف حالة خاصة لهذا الحدث
  }

  int? categoryId;

  final TextEditingController nameProductController = TextEditingController();
  final TextEditingController productPriceController = TextEditingController();
  final TextEditingController productDescriptionsController = TextEditingController();

  final imageController = TextEditingController();

  final picker = ImagePicker();
  bool isPickingImage = false;
  File? mealsImage;

  ProductManagementCubit? productManagementCubit;
  AddMealsProviderModel? addMealsProviderModel;

  Future<void> addMeals() async {
    emit(AddMealsLoadingState());

    final response = await userRepository.addMeals(
      categoryId: categoryId!,
      name: nameProductController.text,
      price: int.tryParse(productPriceController.text) ?? 0,
      description: productDescriptionsController.text,
      imageFile: mealsImage,
    );

    response.fold(
      (errorMessage) => emit(AddMealsFailedState(error: errorMessage)),
      (signInModel) async {
        addMealsProviderModel = signInModel;
        emit(AddMealsSuccessState());
        nameProductController.clear();
        productPriceController.clear();
        productDescriptionsController.clear();
        categoryId = 0;
        mealsImage = null;
        getAllMeals();
      },
    );
  }

  bool _isPickingImage = false;

  Future<void> uploadImageMeals(TextEditingController imageController) async {
    if (_isPickingImage) return;
    _isPickingImage = true;

    emit(ImagePickedLoadingState());
    try {
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        mealsImage = File(pickedFile.path);
        String fileName = pickedFile.path.split('/').last;
        imageController.text = fileName;
        log(fileName.toString());
        emit(ImagePickedSuccessState());
      } else {
        log('No image selected');
        emit(ImagePickedErrorState());
      }
    } finally {
      _isPickingImage = false;
    }
  }

  ShowOneMealsProviderModel? showOneMealsProviderModel;
  Future<void> showOneMeal({required int id}) async {
    emit(ShowOneMealsLoadingState());

    final response = await userRepository.showOneMeals(id: id);
    response.fold(
      (errorMessage) => emit(ShowOneMealsFailedState(error: errorMessage)),
      (signInModel) async {
        showOneMealsProviderModel = signInModel;

        nameProductController.text = showOneMealsProviderModel!.data!.name!;

        productPriceController.text = showOneMealsProviderModel!.data!.price!;

        productDescriptionsController.text = showOneMealsProviderModel!.data!.description!;

        if (showOneMealsProviderModel!.data!.image != null) {
          mealsImage = File(showOneMealsProviderModel!.data!.image!);
        } else {
          mealsImage = null;
        }

        emit(ShowOneMealsSuccessState());
      },
    );
  }

  Future<void> updateMeals({required int id}) async {
    emit(UpdateMealsLoadingState());

    dynamic imageFile;

    if (mealsImage == null && addMealsProviderModel?.data?.image != null) {
      imageFile = addMealsProviderModel!.data!.image;
    } else if (mealsImage != null) {
      if (mealsImage is File) {
        imageFile = await MultipartFile.fromFile(
          (mealsImage as File).path,
          filename: (mealsImage as File).path.split('/').last,
        );
      } else if (mealsImage is String) {
        imageFile = mealsImage;
      }
    }

    final formData = FormData.fromMap({
      "category_id": categoryId ?? addMealsProviderModel?.data?.categoryId ?? 0,
      "name": nameProductController.text.isEmpty ? addMealsProviderModel!.data!.name! : nameProductController.text,
      "price": productPriceController.text.isEmpty
          ? int.tryParse(addMealsProviderModel!.data!.price!) ?? 1
          : int.tryParse(productPriceController.text) ?? 1,
      "description": productDescriptionsController.text.isEmpty
          ? addMealsProviderModel!.data!.description!
          : productDescriptionsController.text,
      "image": imageFile,
    });

    try {
      final response = await userRepository.updateMeals(
        id: id,
        formData: formData,
      );

      response.fold(
        (errorMessage) {
          emit(UpdateMealsFailedState(error: errorMessage));
        },
        (signInModel) async {
          addMealsProviderModel = signInModel;
          nameProductController.clear();
          productPriceController.clear();
          productDescriptionsController.clear();
          categoryId = 0;
          mealsImage = null;
          getAllMeals();
          emit(UpdateMealsSuccessState());
        },
      );
    } catch (e) {
      emit(UpdateMealsFailedState(error: 'Failed to update: ${e.toString()}'));
    }
  }
}
