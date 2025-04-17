import 'dart:developer';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../../core/helpers/di/di.dart';
import '../../../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../../core/models/provider/commission/all_commission_model.dart';
import '../../../../../../core/models/provider/commission/commiosn_bank_model.dart';

part 'commission_state.dart';

class CommissionCubit extends Cubit<CommissionState> {
  CommissionCubit() : super(CommissionInitial());

  static CommissionCubit of(context) => BlocProvider.of(context);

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
    bool isValidEmail =
        RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
            .hasMatch(value);

    if (!isValidEmail) {
      return 'Please enter a valid email address'.tr;
    }

    return null; // ✅ التحقق ناجح
  }

  bool isValidFile(String filePath) {
    final allowedExtensions = ['.jpg', '.jpeg', '.png', '.pdf'];
    final extension =
        filePath.substring(filePath.lastIndexOf('.')).toLowerCase();
    return allowedExtensions.contains(extension);
  }

  CommissionAllModel? commissionAllModel;
  Future<void> getCommission() async {
    emit(CommissionLoading());

    final response = await di<Repository>().getAllCommission();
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

    final response = await di<Repository>().sendCommissionBank(
      name: name.text,
      email: email.text,
      phone: phone.text,
      amountSold: price.text,
      amountDue: viewDueFees.text,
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
