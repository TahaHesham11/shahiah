part of '../more_imports.dart';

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
    // SplashCubit.of(NamedNavigatorImpl.context).getCitiesByRegionId(cubit.profileData?.regionId);
    cubit.nameController.text = cubit.profileData?.fullName ?? '';
    cubit.phoneController.text = cubit.profileData?.phone ?? '';
    cubit.emailController.text = cubit.profileData?.email ?? '';
    cubit.regionController = DropListModel(
      id: cubit.profileData?.regionId,
      // name: cubit.profileData?.region?.name,
      // value: cubit.profileData?.region?.id,
    );
    cubit.cityController = DropListModel(
      id: cubit.profileData?.cityId,
      // name: cubit.profileData?.city?.name,
      // value: cubit.profileData?.city?.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.kPrimary,
        title: AppText('Update Profile'.tr, size: 16, color: AppColors.kWhite, weight: FontWeight.w700),
      ),
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          final cubit = ProfileCubit.of(context);

          return Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.kPrimaryWithOpacity,
              borderRadius: BorderRadius.all(Radius.circular(20.r)),
            ),
            child: StateConditionalBuilder(
              loadingCondition: state is LoadingProfileState,
              errorCondition: state is ErrorProfileState,
              errorBuilder: (context) => const SizedBox(),
              loadingBuilder: (context) => const AppLoader(),
              fallback: (context) {
                // PrintLog.w(cubit.profileData?.toJson());
                return Form(
                  key: cubit.formKey,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        CustomTextField(
                          hint: 'enter first name'.tr,
                          label: 'first name'.tr,
                          labelColor: AppColors.kPrimary,
                          controller: cubit.nameController,
                          validation: AppValidators.name,
                        ),
                        CustomTextField(
                          hint: 'Enter Phone Number'.tr,
                          label: 'phone number'.tr,
                          labelColor: AppColors.kPrimary,
                          controller: cubit.phoneController,
                          validation: AppValidators.name,
                        ),
                        CustomTextField(
                          hint: 'enter your email'.tr,
                          label: 'email'.tr,
                          labelColor: AppColors.kPrimary,
                          controller: cubit.emailController,
                          validation: AppValidators.name,
                        ),
                        // CustomTextField(
                        //   hint: 'enter you region'.tr,
                        //   label: 'region'.tr,
                        //   labelColor: AppColors.kPrimary,
                        //   // controller: cubit.nameController,
                        //   validation: AppValidators.name,
                        // ),
                        // CustomTextField(
                        //   hint: 'enter your city'.tr,
                        //   label: 'city'.tr,
                        //   labelColor: AppColors.kPrimary,
                        //   // controller: cubit.nameController,
                        //   validation: AppValidators.name,
                        // ),
                        // CustomTextField(
                        //   hint: 'enter your city'.tr,
                        //   label: 'city'.tr,
                        //   labelColor: AppColors.kPrimary,
                        //   // controller: cubit.nameController,
                        //   validation: AppValidators.name,
                        // ),
                        // id number
                        ///
                        16.sbH,
                        // CustomDropList(
                        //   initialValue: cubit.regionController,
                        //   list: cubit.region?.data?.map((e) => DropListModel(id: e.id, name: e.name)).toList() ?? [],
                        //   onChanged: (value) {
                        //     cubit.cities = null;
                        //     cubit.regionController = value;
                        //     cubit.getCities(value.id!);
                        //   },
                        // ),
                        //
                        // 16.sbH,
                        // if (state is GetCitiesLoadingState)
                        //   const AppLoader()
                        // else if (cubit.cities != null) ...[
                        //   CustomDropList(
                        //     initialValue: cubit.cityController,
                        //     list: cubit.cities?.data?.map((e) => DropListModel(id: e.id, name: e.name)).toList() ?? [],
                        //     onChanged: (value) {
                        //       setState(() => cubit.cityController = value);
                        //     },
                        //   ),
                        // ],
                        32.sbH,
                        CustomButton(
                          isLoading: state is LoadingUpdateProfileState,
                          buttonText: 'Update Profile'.tr,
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
            ),
          );
        },
      ),
    );
  }
}
