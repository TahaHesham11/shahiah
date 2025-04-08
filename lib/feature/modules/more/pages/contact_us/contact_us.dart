// ignore_for_file: unused_element

part of '../../more_imports.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _typeController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _typeController.dispose();
    _titleController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.kPrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.kWhite),
          onPressed: () => NamedNavigatorImpl.pop(),
        ),
        title: AppText('Contact Us'.tr, size: 16, color: AppColors.kWhite, weight: FontWeight.w700),
      ),
      body: BlocProvider(
        create: (context) => di<ContactUsCubit>(),
        child: BlocConsumer<ContactUsCubit, ContactUsState>(
          listener: (context, state) {
            if (state is SuccessContactUsState) {
              showSuccessToast(state.message);
              _typeController.clear();
              _titleController.clear();
              _messageController.clear();
              NamedNavigatorImpl.pop();
            }
            if (state is ErrorContactUsState) {
              showErrorToast(state.message);
            }
          },
          builder: (context, state) {
            final cubit = ContactUsCubit.of(context);
            // final profileCubit = ProfileCubit.of(context);
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              child: Column(
                children: [
                  Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText('message type'.tr, size: 12.sp, weight: FontWeight.w500),
                        5.sbH,
                        TextFormField(
                          controller: _typeController,
                          decoration: _inputDecoration(hint: 'message type'.tr),
                          validator: AppValidators.defaultValidator,
                        ),
                        20.sbH,
                        AppText('message title'.tr, size: 12.sp, weight: FontWeight.w500),
                        5.sbH,
                        TextFormField(
                          controller: _titleController,
                          decoration: _inputDecoration(hint: 'message title'.tr),
                          validator: AppValidators.defaultValidator,
                        ),
                        20.sbH,
                        AppText('message description'.tr, size: 12.sp, weight: FontWeight.w500),
                        5.sbH,
                        TextFormField(
                          controller: _messageController,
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
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                            ),
                            onPressed: () {
                              if (!_formKey.currentState!.validate()) return;
                              cubit.contactUs(
                                type: _typeController.text,
                                subject: _titleController.text,
                                message: _messageController.text,
                              );
                            },
                            child: AppText('send'.tr, size: 18, color: Colors.white),
                          ),
                        ),
                        30.sbH,
                        // if (profileCubit.settings?.data?.isEmpty ?? true)
                        //   Wrap(
                        //     alignment: WrapAlignment.center,
                        //     children: List.generate(
                        //       profileCubit.settings?.data?.length ?? 0,
                        //       (index) {
                        //         final model = profileCubit.settings?.data?[index];
                        //         return _socialIcon(model?.key ?? '', model?.link ?? '');
                        //       },
                        //     ),
                        //   ),
                        // SettingsIconsWidget(settings: profileCubit.settings!.data!),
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
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
    ),
  );
}

Widget _socialIcon(String key, String url) {
  if (_getImage(key) == '') return const SizedBox();
  return IconButton(
    padding: const EdgeInsets.symmetric(horizontal: 8),
    icon: SvgPicture.asset(
      _getImage(key),
      width: 30,
      height: 30,
    ),
    onPressed: () => launchURL(url),
  );
}

String _getImage(String key) {
  switch (key) {
    case 'twitter':
      return AppImages.twitter;
    case 'instagram':
      return AppImages.instagram;
    case 'facebook':
      return AppImages.facebook;
    case 'youtube':
      return AppImages.youtube;
    case 'whatsapp':
      return AppImages.whatsapp;
    case 'tiktok':
      return AppImages.tiktok;
    case 'snapchat':
      return AppImages.snapchat;
    case 'linkedin':
      return AppImages.linkedin;
    default:
      return '';
  }
}

class SettingsIconsWidget extends StatelessWidget {
  final List<SettingsData> settings;

  const SettingsIconsWidget({super.key, required this.settings});

  @override
  Widget build(BuildContext context) {
    List<SettingsData> imageSettings = settings.where((item) => item.type == 'image' && item.image != '').toList();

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
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.image_not_supported, size: 50, color: Colors.grey),
            ),
            Text(setting.key ?? '', style: const TextStyle(fontSize: 12))
          ],
        );
      }).toList(),
    );
  }
}
