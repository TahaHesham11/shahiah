import 'package:flutter/material.dart';
import '../register/sign_up_view.dart';
import '../../layout/layout_screen.dart';
import '../../../../common/app_text.dart';
import '../../../../core/helpers/di/di.dart';
import '../../../../common/alert_message.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../common/btn/custom_btn.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../common/custom_text_field.dart';
import '../forget_password/forget_password_view.dart';
import '../../../../core/helpers/local/enum_init.dart';
import '../../../../core/helpers/local/cache_helper.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/validator/order_validators.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../../../../core/models/user_response/login_response.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../core/helpers/local/user_preferences/user_preferences_helper.dart';


part 'cubit/login_cubit.dart';
part 'cubit/login_state.dart';
part 'login_view.dart';
part 'widgets/login_body/family_tab.dart';
part 'widgets/welcome_widget.dart';
