import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../common/alert_message.dart';
import '../../../../core/models/cities/region_response.dart';
import '../../../../core/models/general_response.dart';
import '../../../../core/models/notifications.dart';
import '../../../../core/models/orders_model/order_by_id_model.dart';
import '../../../../core/models/orders_model/order_model.dart';
import '../../../../core/models/pages/content_response.dart';
import '../../../../core/models/pages/faqs_response.dart';
import '../../../../core/models/settings_response.dart';
import '../../../../core/models/user_response/login_response.dart';
import '../../../../feature/auth/login/login_imports.dart';
import '../../../../feature/modules/orders/cubit/orders_cubit.dart';
import '../../di/di.dart';
import '../../navigator/named_navigator_impl.dart';
import '../dio/dio_helper.dart';
import '../remote/api_endpoints.dart';

part 'repository.dart';
part 'repository_extension.dart';
part 'repository_impl.dart';
