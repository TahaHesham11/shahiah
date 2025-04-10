import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../data/date_source/remote/api/api_consumer.dart';
import '../../../../../data/date_source/remote/api/dio_consumer.dart';
import '../../../../../data/repositories/provider_repository.dart';

part 'add_product_state.dart';

class AddProductCubit extends Cubit<AddProductState> {
  ApiConsumer? api;

  AddProductCubit() : super(AddProductInitial());

  UserRepository userRepository = UserRepository(api: DioConsumer(dio: Dio()));

  static AddProductCubit get(context) => BlocProvider.of(context);

  // Future<void> uploadImageMeals(TextEditingController imageController) async {
  //   if (isPickingImage) return;
  //   isPickingImage = true;
  //
  //   emit(ImagePickedLoadingState());
  //   try {
  //     final pickedFile = await picker.pickImage(source: ImageSource.gallery);
  //     if (pickedFile != null) {
  //       File selectedFile = File(pickedFile.path);
  //       int fileSize = await selectedFile.length(); // الحجم بالبايت
  //
  //       // الحد الأقصى 3 ميجا بايت = 3 * 1024 * 1024
  //       const int maxSizeInBytes = 3 * 1024 * 1024;
  //
  //       if (fileSize > maxSizeInBytes) {
  //         emit(ImagePickedErrorState());
  //         log(
  //             "❌ حجم الصورة أكبر من 3 ميجا (${(fileSize / (1024 * 1024)).toStringAsFixed(2)} MB)");
  //         return;
  //       }
  //
  //       String fileName = pickedFile.path.split('/').last;
  //       String fileExtension = fileName.split('.').last.toLowerCase();
  //
  //       List<String> allowedExtensions = ['jpeg', 'png', 'jpg', 'webp'];
  //       if (!allowedExtensions.contains(fileExtension)) {
  //         emit(ImagePickedErrorState());
  //         log("❌ صيغة الصورة غير مدعومة: $fileExtension");
  //         return;
  //       }
  //
  //       mealsImage = selectedFile;
  //       imageController.text = fileName;
  //       log(
  //           "✅ Image Selected: $fileName (${(fileSize / (1024 * 1024)).toStringAsFixed(2)} MB)");
  //
  //       emit(ImagePickedSuccessState());
  //     } else {
  //       log('❌ لم يتم اختيار صورة');
  //       emit(ImagePickedErrorState());
  //     }
  //   } finally {
  //     isPickingImage = false;
  //   }
  // }
}
// Future<void> addMeals() async {
//   try {
//     FormData formData = FormData.fromMap({
//       'category_id': 1,
//       'name': nameProductController.text,
//       'price': int.tryParse(productPriceController.text) ?? 0,
//       'description': productDescriptionsController.text,
//       "image": await dio.MultipartFile.fromFile(
//         mealsImage.path,
//         filename: mealsImage.path.split('/').last,
//       ),
//     });
//
//     final response = await api!.post(ConstantApi.meals, data: formData);
//
//     addMealsProviderModel = AddMealsProviderModel.fromJson(response.data);
//     emit(AddMealsSuccessState());
//   } catch (e, stacktrace) {
//     log("Error: ${e.toString()}");
//     log("StackTrace: $stacktrace");
//     emit(AddMealsFailedState(error: e.toString()));
//   }
// }
