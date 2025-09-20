import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:flutter_base/src/core/error/failure.dart';
import 'package:flutter_base/src/features/auth/data/models/city_model.dart';
import 'package:flutter_base/src/features/real_estate/data/models/init_property_by_location_model.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:multiple_result/multiple_result.dart';
import '../../../../core/shared/base_model.dart';
import '../../../../core/standard/use_case.dart';
import '../../data/imports/data_imports.dart';
import '../../data/models/property_details_model.dart';

part '../use_case/real_esates_use_case.dart';
part '../use_case/update_apartment_use_case.dart';