import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../common/alert_message.dart';
import '../../../../feature/auth/login/login_imports.dart';
import '../../../consts/enums.dart';
import '../../../models/chat/get_all_message_response.dart';
import '../../../models/chat/send_message_response.dart';
import '../../../models/chat/show_chat_response.dart';
import '../../../models/cities/cities_model.dart';
import '../../../models/cities/countries_model.dart';
import '../../../models/cities/regions_model.dart';
import '../../../models/favorites_response.dart';
import '../../../models/general_response.dart';
import '../../../models/home/categories_model.dart';
import '../../../models/home/families_details_model.dart';
import '../../../models/home/families_model.dart';
import '../../../models/home/products_model.dart';
import '../../../models/home/slider_res.dart';
import '../../../models/pages/content_response.dart';
import '../../../models/pages/faqs_response.dart';
import '../../../models/pages/settings_response.dart';
import '../../../models/user_response/login_response.dart';
import '../../di/di.dart';
import '../../local/user_preferences/user_preferences_helper.dart';
import '../../navigator/named_navigator_impl.dart';
import '../dio/dio_helper.dart';
import '../remote/api_endpoints.dart';

part 'repository.dart';
part 'repository_extension.dart';
part 'repository_impl.dart';
