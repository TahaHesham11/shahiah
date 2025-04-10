import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shahiah/features/data/models/provider/commission/commiosn_bank_model.dart';
import 'package:shahiah/translation/all_translation.dart';

import '../../../../../data/date_source/remote/api/dio_consumer.dart';
import '../../../../../data/models/provider/commission/all_commission_model.dart';
import '../../../../../data/repositories/provider_repository.dart';

part 'commission_state.dart';

class CommissionCubit extends Cubit<CommissionState> {
  UserRepository userRepository = UserRepository(api: DioConsumer(dio: Dio()));

  CommissionCubit() : super(CommissionInitial());

  static CommissionCubit get(context) => BlocProvider.of(context);

  final price = TextEditingController();
  final viewDueFees = TextEditingController();
  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final imageBank = TextEditingController();
  final formKey = GlobalKey<FormState>();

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

  bool isValidFile(String filePath) {
    final allowedExtensions = ['.jpg', '.jpeg', '.png', '.pdf'];
    final extension = filePath.substring(filePath.lastIndexOf('.')).toLowerCase();
    return allowedExtensions.contains(extension);
  }

  CommissionAllModel? commissionAllModel;
  Future<void> getCommission() async {
    emit(CommissionLoading());

    final response = await userRepository.getAllCommission();
    response.fold(
      (errorMessage) => emit(CommissionFailed()),
      (signInModel) async {
        commissionAllModel = signInModel;

        emit(CommissionSuccess());
      },
    );
  }

  void clearData() {
    name.clear();
    email.clear();
    phone.clear();
    price.clear();
    viewDueFees.clear();
    image = null;
  }

  CommissionBankModel? commissionBankModel;
  Future<void> sendCommissionBank() async {
    emit(CommissionBankLoading());

    final response = await userRepository.sendCommissionBank(
      name: name,
      email: email,
      phone: phone,
      amountSold: price,
      amountDue: viewDueFees,
      imageFile: image,
    );

    response.fold(
      (errorMessage) => emit(CommissionBankFailed()),
      (signInModel) {
        commissionBankModel = signInModel;
        emit(CommissionBankSuccess());
        getCommission();
        clearData();
      },
    );
  }

  File? image;
  bool isPickingImage = false;
  final picker = ImagePicker();

  Future<void> getImage({required TextEditingController imageBank}) async {
    if (isPickingImage) return;
    isPickingImage = true;

    emit(BusinessImagePickedLoadingState());
    try {
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        image = File(pickedFile.path);
        String fileName = pickedFile.path.split('/').last;
        imageBank.text = fileName;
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
}
