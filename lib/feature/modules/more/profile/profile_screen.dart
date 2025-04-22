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
    cubit.getRegionsByCountryId();
    cubit.getCitiesByRegionId(cubit.profileData?.regionData?.id);
    cubit.getDistrictsByCityId(cubit.profileData?.cityData?.id);
    cubit.gender = cubit.profileData?.gender;
    cubit.selectedRegion = DropListModel(
      id: cubit.profileData?.regionData?.id,
      name: cubit.profileData?.regionData?.name,
      value: cubit.profileData?.regionData?.id,
    );
    cubit.selectedCity = DropListModel(
      id: cubit.profileData?.cityData?.id,
      name: cubit.profileData?.cityData?.name,
      value: cubit.profileData?.cityData?.id,
    );
    cubit.selectedDistricts = DropListModel(
      id: cubit.profileData?.districtData?.id,
      name: cubit.profileData?.districtData?.name,
      value: cubit.profileData?.districtData?.id,
    );
    cubit.nameController.text = cubit.profileData?.fullName ?? '';
    cubit.phoneController.text = cubit.profileData?.phone ?? '';
    cubit.emailController.text = cubit.profileData?.email ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.kPrimary,
        title: AppText('Update Profile'.tr,
            size: 16, color: AppColors.kWhite, weight: FontWeight.w700),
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
                return Form(
                  key: cubit.formKey,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        CustomTextField(
                          // isReadOnly: cubit.isEdit == true,
                          hint: 'ادخل الاسم',
                          label: 'الاسم'.tr,
                          labelColor: AppColors.kPrimary,
                          controller: cubit.nameController,
                          validation: AppValidators.name,
                        ),
                        CustomTextField(
                          // isReadOnly: cubit.isEdit == true,
                          hint: 'Enter Phone Number'.tr,
                          label: 'رقم الهاتف',
                          labelColor: AppColors.kPrimary,
                          controller: cubit.phoneController,
                          validation: AppValidators.name,
                        ),
                        CustomTextField(
                          // isReadOnly: cubit.isEdit == true,
                          hint: 'ادخل البريد الالكتروني',
                          label: 'email'.tr,
                          labelColor: AppColors.kPrimary,
                          controller: cubit.emailController,
                          validation: AppValidators.name,
                        ),
                        CustomTextField(
                          isReadOnly: true,
                          hint: 'تاريخ التسجيل',
                          label: 'تاريخ التسجيل'.tr,
                          labelColor: AppColors.kPrimary,
                          controller: TextEditingController(
                              text: DateFormat('dd-MM-yyyy', 'en')
                                  .format(cubit.profileData!.createdAt!)),
                          validation: AppValidators.name,
                        ),
                        12.sbH,
                        RegisterDropDown(
                          hint: 'select gender'.tr,
                          value: cubit.gender,
                          // isEnabled: cubit.isEdit == true,
                          onChanged: (v) => cubit.selectGender(v!),
                          items: cubit.genderList,
                        ),
                        const ProfileDropdownFields(),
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

class ProfileDropdownFields extends StatelessWidget {
  const ProfileDropdownFields({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final cubit = ProfileCubit.of(context);
        return Column(
          children: [
            24.sbH,
            Skeletonizer(
              effect: const PulseEffect(),
              enabled: state is GetRegionsLoading,
              child: CustomDropList(
                // isReadOnly: cubit.isEdit == true,
                hintText: 'region'.tr,
                initialValue: cubit.selectedRegion,
                list: cubit.regionsNameList ?? [],
                onChanged: (p0) async {
                  cubit.selectedRegion = p0;
                  cubit.getRegionIdByName();
                  await cubit.getCitiesByRegionId();
                },
              ),
            ),
            if (cubit.selectedRegion != null) ...[
              24.sbH,
              Skeletonizer(
                effect: const PulseEffect(),
                enabled: state is GetCitiesLoading,
                child: CustomDropList(
                  // isReadOnly: cubit.isEdit == true,
                  hintText: 'city'.tr,
                  initialValue: cubit.selectedCity,
                  list: cubit.citiesNameList ?? [],
                  onChanged: (p0) async {
                    cubit.selectedCity = p0;
                    cubit.getCityIdByName();
                    await cubit.getDistrictsByCityId();
                  },
                ),
              ),
            ],
            if (cubit.selectedCity != null) ...[
              24.sbH,
              Skeletonizer(
                effect: const PulseEffect(),
                enabled: state is GetDistrictsLoading,
                child: CustomDropList(
                  // isReadOnly: cubit.isEdit == true,
                  hintText: 'districts'.tr,
                  initialValue: cubit.selectedDistricts,
                  list: cubit.districtsNameList ?? [],
                  onChanged: (p0) {
                    log(p0.toString());
                    cubit.selectedDistricts = p0;
                    cubit.getDistrictIdByName();
                  },
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
