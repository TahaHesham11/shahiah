import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'edit_product_state.dart';

class EditProductCubit extends Cubit<EditProductState> {
  EditProductCubit() : super(EditProductInitial());

  static EditProductCubit get(context) => BlocProvider.of(context);

  final TextEditingController nameProductController = TextEditingController();
  final TextEditingController productPriceController = TextEditingController();
  final TextEditingController productDescriptionsController =
      TextEditingController();
  List<String> list = ['محمر, مندي ,مشويات'];
}
