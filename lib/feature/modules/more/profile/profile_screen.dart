import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/app_text.dart';
import '../../../../common/btn/custom_button.dart';
import '../../../../common/custom_drop_list.dart';
import '../../../../common/custom_text_field.dart';
import '../../../../common/loader/app_loader.dart';
import '../../../../common/state_conditional_builder.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../../../../core/helpers/validator/order_validators.dart';
import 'profile_cubit.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    final cubit = ProfileCubit.of(context);

    cubit.firstNameController.text = cubit.profileData?.fName ?? '';
    cubit.lastNameController.text = cubit.profileData?.lName ?? '';
    cubit.statusController.text = cubit.profileData?.status ?? '';
    cubit.regionController = DropListModel(
      id: cubit.profileData?.region?.id,
      name: cubit.profileData?.region?.name,
      value: cubit.profileData?.region?.id,
    );
    cubit.cityController = DropListModel(
      id: cubit.profileData?.city?.id,
      name: cubit.profileData?.city?.name,
      value: cubit.profileData?.city?.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.kPrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.kWhite),
          onPressed: () => Navigator.pop(context),
        ),
        title: AppText('Update Profile'.tr(), size: 16, color: AppColors.kWhite, weight: FontWeight.w700),
      ),
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          final cubit = ProfileCubit.of(context);

          return StateConditionalBuilder(
            loadingCondition: state is LoadingProfileState,
            errorCondition: state is ErrorProfileState,
            errorBuilder: (context) => const SizedBox(),
            loadingBuilder: (context) => const AppLoader(),
            fallback: (context) {
              return Form(
                key: cubit.formKey,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      32.sbH,

                      ///
                      // name
                      CustomTextField(
                        hint: 'enter first name'.tr(),
                        label: 'first name'.tr(),
                        controller: cubit.firstNameController,
                        validation: AppValidators.name,
                      ),
                      CustomTextField(
                        hint: 'enter last name'.tr(),
                        label: 'last name'.tr(),
                        controller: cubit.lastNameController,
                        validation: AppValidators.name,
                      ),
                      // id number
                      CustomTextField(hint: '${cubit.profileData?.uuid}', label: 'id number'.tr(), isReadOnly: true),

                      ///
                      16.sbH,
                      CustomDropList(
                        initialValue: cubit.regionController,
                        list: cubit.region?.data?.map((e) => DropListModel(id: e.id, name: e.name)).toList() ?? [],
                        onChanged: (value) {
                          cubit.cities = null;
                          cubit.regionController = value;
                          cubit.getCities(value.id!);
                        },
                      ),

                      16.sbH,
                      if (state is GetCitiesLoadingState)
                        const AppLoader()
                      else if (cubit.cities != null) ...[
                        CustomDropList(
                          initialValue: cubit.cityController,
                          list: cubit.cities?.data?.map((e) => DropListModel(id: e.id, name: e.name)).toList() ?? [],
                          onChanged: (value) {
                            setState(() => cubit.cityController = value);
                          },
                        ),
                      ],
                      32.sbH,
                      CustomButton(
                        isLoading: state is LoadingUpdateProfileState,
                        buttonText: 'Update Profile'.tr(),
                        onBtnTap: () {
                          FocusNode().unfocus();
                          if (!cubit.formKey.currentState!.validate()) return;
                          cubit.editProfile();
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
