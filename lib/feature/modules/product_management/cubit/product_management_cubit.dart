import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/helpers/di/di.dart';
import '../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../core/models/cities/city_model.dart';
import '../../../../core/models/home/products_model.dart';
import '../../../../core/models/provider/meals/add_meals_provider_model.dart';
import '../../../../core/models/provider/meals/delete_one_meals_provider_model.dart';
import '../../../../core/models/provider/meals/get_category_provider_model.dart';
import '../../../../core/models/provider/meals/show_one_meal_provider_model.dart';

part 'product_management_state.dart';

class ProductManagementCubit extends Cubit<ProductManagementState> {
  ProductManagementCubit() : super(ProductManagementInitial());

  static ProductManagementCubit of(context) => BlocProvider.of(context);

  final TextEditingController searchController = TextEditingController();

  Future<void> init() async {
    await getAllMeals();
    await getCategory();
  }

  ProductsResponse? getAllMealsProviderModel;

  Future<void> getAllMeals({String? name, int? categoryId}) async {
    emit(GetAllMealsLoading());

    final response = await di<Repository>().getMealsProductProvider();
    response.fold(
      (errorMessage) => emit(GetAllMealsFailed(errorMessage)),
      (r) async {
        getAllMealsProviderModel = r;

        print(getAllMealsProviderModel!.data!.data!.length);
        emit(GetAllMealsSuccess());
      },
    );
  }

  DeleteOneMealsProviderModel? deleteOneMealsProviderModel;
  Future<void> deleteOneMeals({required int id}) async {
    emit(DeleteOneMealsLoading());

    final response = await di<Repository>().deleteOneMeals(id);
    response.fold(
      (errorMessage) => emit(DeleteOneMealsFailed(errorMessage)),
      (signInModel) async {
        deleteOneMealsProviderModel = signInModel;

        getAllMeals();
        emit(DeleteOneMealsSuccess());
      },
    );
  }

  List<CityModel>? categoriesList;

  GetCategoryProviderModel? getCategoryProviderModel;
  Future<void> getCategory() async {
    emit(GetCategoryLoading());

    final response = await di<Repository>().getCategory();
    response.fold(
      (errorMessage) => emit(GetCategoryFailed(errorMessage)),
      (signInModel) async {
        getCategoryProviderModel = signInModel;
        categoriesList = signInModel.data; // <--- هنا التحديث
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
  final TextEditingController productDescriptionsController =
      TextEditingController();

  final imageController = TextEditingController();

  final picker = ImagePicker();
  bool isPickingImage = false;
  File? mealsImage;

  ProductManagementCubit? productManagementCubit;
  AddMealsProviderModel? addMealsProviderModel;

  Future<void> addMeals() async {
    emit(AddMealsLoadingState());

    final response = await di<Repository>().addMeals(
      categoryId: categoryId!,
      name: nameProductController.text,
      price: int.tryParse(productPriceController.text) ?? 0,
      description: productDescriptionsController.text,
      imageFile: mealsImage,
    );

    response.fold(
      (errorMessage) => emit(AddMealsFailedState(errorMessage)),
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

    final response = await di<Repository>().showOneMeals(id);
    response.fold(
      (errorMessage) => emit(ShowOneMealsFailedState(errorMessage)),
      (signInModel) async {
        showOneMealsProviderModel = signInModel;

        nameProductController.text = showOneMealsProviderModel!.data!.name!;

        productPriceController.text = showOneMealsProviderModel!.data!.price!;

        productDescriptionsController.text =
            showOneMealsProviderModel!.data!.description!;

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

    // فقط إذا mealsImage موجودة ويتم رفع صورة جديدة
    if (mealsImage != null && mealsImage is File) {
      imageFile = await MultipartFile.fromFile(
        (mealsImage as File).path,
        filename: (mealsImage as File).path.split('/').last,
      );
    }

    // تجهيز البيانات بدون الصورة إذا لم يتم رفع صورة جديدة
    final formDataMap = {
      'category_id': categoryId ?? addMealsProviderModel?.data?.categoryId ?? 0,
      'name': nameProductController.text.isEmpty
          ? addMealsProviderModel!.data!.name!
          : nameProductController.text,
      'price': productPriceController.text.isEmpty
          ? int.tryParse(addMealsProviderModel!.data!.price!) ?? 1
          : int.tryParse(productPriceController.text) ?? 1,
      'description': productDescriptionsController.text.isEmpty
          ? addMealsProviderModel!.data!.description!
          : productDescriptionsController.text,
    };

    // فقط أضف الصورة إذا كانت موجودة
    if (imageFile != null) {
      formDataMap['image'] = imageFile;
    }

    final formData = FormData.fromMap(formDataMap);

    try {
      final response = await di<Repository>().updateMeals(id, formData);

      response.fold(
        (errorMessage) {
          emit(UpdateMealsFailedState(errorMessage));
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
      emit(UpdateMealsFailedState('Failed to update: ${e.toString()}'));
    }
  }
}
