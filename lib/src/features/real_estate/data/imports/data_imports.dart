import 'package:flutter_base/src/config/res/constants_manager.dart';
import 'package:flutter_base/src/core/error/failure.dart';
import 'package:flutter_base/src/core/extensions/error_handler_extension.dart';
import 'package:flutter_base/src/core/network/api_endpoints.dart';
import 'package:flutter_base/src/core/network/network_request.dart';
import 'package:flutter_base/src/core/shared/base_model.dart';
import 'package:flutter_base/src/core/shared/models/user_model.dart';
import 'package:flutter_base/src/features/auth/data/models/city_model.dart';
import 'package:flutter_base/src/features/real_estate/data/models/init_property_by_location_model.dart';
import 'package:flutter_base/src/features/real_estate/data/models/property_details_model.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:multiple_result/multiple_result.dart';

import '../../../../core/network/network_service.dart';
import '../../../../core/shared/cubits/user_cubit/user_cubit.dart';
import '../../../../core/widgets/custom_messages.dart';
import '../../domain/imports/domain_imports.dart';

part '../data_sources/real_estate_remote_data_source.dart';
part '../repositories/real_estate_repository.dart';
