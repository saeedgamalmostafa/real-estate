import 'package:flutter_base/src/config/res/constants_manager.dart';
import 'package:flutter_base/src/core/error/failure.dart';
import 'package:flutter_base/src/core/extensions/error_handler_extension.dart';
import 'package:flutter_base/src/core/network/api_endpoints.dart';
import 'package:flutter_base/src/core/network/network_request.dart';
import 'package:flutter_base/src/core/shared/base_model.dart';
import 'package:flutter_base/src/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:flutter_base/src/core/shared/models/user_model.dart';
import 'package:flutter_base/src/features/auth/data/models/city_model.dart';
import 'package:multiple_result/multiple_result.dart';

import '../../../../core/network/network_service.dart';
import '../../domain/imports/domain_imports.dart';

part '../data_sources/auth_remote_data_source.dart';
part '../repositories/auth_repository.dart';
