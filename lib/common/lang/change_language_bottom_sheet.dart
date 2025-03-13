import 'package:flutter/material.dart';

import '../../core/helpers/extensions.dart';
import '../../core/helpers/navigator/named_navigator_impl.dart';
import '../../core/helpers/translation/all_translation.dart';
import '../../core/helpers/translation/main_app_bloc.dart';
import 'custom_radio_botton_card.dart';

class ChangeLanguageBottomSheet extends StatelessWidget {
  const ChangeLanguageBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<String>(
      stream: mainAppBloc.langStream,
      builder: (context, snapshot) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomRadioButtonCard(
                title: 'arabic'.tr,
                onTap: () async {
                  mainAppBloc.updateLang('ar');
                  changeLanguage('ar');
                  NamedNavigatorImpl.pop();
                },
                isSelect: snapshot.data == 'ar',
                icon: 'saudi',
              ),
              8.sbH,
              CustomRadioButtonCard(
                title: 'english'.tr,
                isSelect: snapshot.data == 'en',
                onTap: () async {
                  mainAppBloc.updateLang('en');
                  changeLanguage('en');
                  NamedNavigatorImpl.pop();
                },
                icon: 'united-states-of-america',
              ),
            ],
          ),
        );
      },
    );
  }
}
