// ignore_for_file: unused_element

part of '../../more_imports.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.kPrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.kWhite),
          onPressed: () => NamedNavigatorImpl.pop(),
        ),
        title: AppText('Contact Us'.tr,
            size: 16, color: AppColors.kWhite, weight: FontWeight.w700),
      ),
      body: BlocProvider(
        create: (context) => di<ContactUsCubit>()..getSocialData(),
        child: BlocConsumer<ContactUsCubit, ContactUsState>(
          listener: (context, state) {
            final cubit = ContactUsCubit.of(context);
            if (state is SuccessContactUsState) {
              cubit.clear();
              showSuccessToastNormal(state.message);
              NamedNavigatorImpl.pop();
            }
            if (state is ErrorContactUsState)
              showErrorToastNormal(state.message);
          },
          builder: (context, state) {
            final cubit = ContactUsCubit.of(context);
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              child: Column(
                children: [
                  Form(
                    key: cubit.formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText('message type'.tr,
                            size: 12.sp, weight: FontWeight.w500),
                        5.sbH,
                        CustomDropdown<DropContactModel>(
                          items: cubit.messageType,
                          hintText: 'نوع الشكوي',
                          listItemBuilder:
                              (context, item, isSelected, onItemSelect) {
                            return Text(
                              item.nameAr,
                              style: TextStyle(
                                color: isSelected ? Colors.blue : Colors.black,
                              ),
                            );
                          },
                          onChanged: (v) {
                            cubit.selectMessageType(v!);
                          },
                        ),
                        20.sbH,
                        AppText('message title'.tr,
                            size: 12.sp, weight: FontWeight.w500),
                        5.sbH,
                        TextFormField(
                          controller: cubit.titleController,
                          decoration:
                              _inputDecoration(hint: 'message title'.tr),
                          validator: AppValidators.defaultValidator,
                        ),
                        20.sbH,
                        AppText('message description'.tr,
                            size: 12.sp, weight: FontWeight.w500),
                        5.sbH,
                        TextFormField(
                          controller: cubit.messageController,
                          maxLines: 4,
                          decoration: _inputDecoration(hint: 'write here'.tr),
                          validator: AppValidators.defaultValidator,
                        ),
                        30.sbH,
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.kPrimary,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.r)),
                            ),
                            onPressed: () {
                              if (cubit.selectedMessageType.id == 0) {
                                showErrorToastNormal(
                                    'please select message type'.tr);
                                return;
                              }
                              if (cubit.formKey.currentState!.validate()) {
                                cubit.contactUs(
                                  type: cubit.selectedMessageType.nameEn
                                      .toString(),
                                  subject: cubit.titleController.text,
                                  message: cubit.messageController.text,
                                );
                              }
                            },
                            child: AppText('send'.tr,
                                size: 18, color: Colors.white),
                          ),
                        ),
                        30.sbH,
                        if (state is GetSocialDataLoadingState)
                          const AppLoader()
                        else
                          // if (cubit.model?.data?.isEmpty ?? true)
                          ...[
                          Center(
                            child: Wrap(
                              alignment: WrapAlignment.center,
                              children: List.generate(
                                cubit.model?.data?.length ?? 0,
                                (index) {
                                  final model = cubit.model?.data?[index];
                                  return _socialIcon(model?.key ?? '',
                                      model?.value.toString() ?? '');
                                },
                              ),
                            ),
                          ),
                          SettingsIconsWidget(settings: cubit.model!.data!),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

InputDecoration _inputDecoration({String? hint}) {
  return InputDecoration(
    hintText: hint,
    contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
  );
}

Widget _socialIcon(String key, String url) {
  if (_getImage(key) == '') return const SizedBox();
  return IconButton(
    padding: const EdgeInsets.symmetric(horizontal: 8),
    icon: SvgPicture.asset(_getImage(key), width: 25, height: 25),
    onPressed: () => launchURL(url),
  );
}

String _getImage(String key) {
  switch (key) {
    case 'twitter_link':
      return AppImages.twitter;
    case 'instagram_link':
      return AppImages.instagram;
    case 'facebook_link':
      return AppImages.facebook;
    case 'youtube_link':
      return AppImages.youtube;
    case 'whatsapp_link':
      return AppImages.whatsapp;
    case 'tiktok_link':
      return AppImages.tiktok;
    case 'snapchat_link':
      return AppImages.snapchat;
    case 'linkedin_link':
      return AppImages.linkedin;
    case 'app_store_link':
      return AppImages.appStore;
    case 'play_store_link':
      return AppImages.playStore;

    default:
      return '';
  }
}

class SettingsIconsWidget extends StatelessWidget {
  final List<SettingsData> settings;

  const SettingsIconsWidget({super.key, required this.settings});

  @override
  Widget build(BuildContext context) {
    List<SettingsData> imageSettings = settings
        .where((item) => item.type == 'image' && item.image != '')
        .toList();

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: imageSettings.map((setting) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.network(
              setting.image ?? '',
              width: 50,
              height: 50,
              errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.image_not_supported,
                  size: 50,
                  color: Colors.grey),
            ),
            Text(setting.key ?? '', style: const TextStyle(fontSize: 12))
          ],
        );
      }).toList(),
    );
  }
}
