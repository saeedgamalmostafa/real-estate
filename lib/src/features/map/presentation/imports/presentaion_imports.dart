import 'dart:typed_data';

import 'package:android_intent_plus/android_intent.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_base/src/config/language/locale_keys.g.dart';
import 'package:flutter_base/src/config/res/app_sizes.dart';
import 'package:flutter_base/src/config/res/assets.gen.dart';
import 'package:flutter_base/src/config/res/color_manager.dart';
import 'package:flutter_base/src/core/extensions/sheet.dart';
import 'package:flutter_base/src/core/extensions/sized_box_helper.dart';

import 'package:flutter_base/src/core/extensions/text_style_extensions.dart';
import 'package:flutter_base/src/core/helpers/lancher_helper.dart';
import 'package:flutter_base/src/core/navigation/navigator.dart';
import 'package:flutter_base/src/core/shared/base_state.dart';
import 'package:flutter_base/src/core/widgets/image_widgets/cached_image.dart';
import 'package:flutter_base/src/core/widgets/text_fields/default_text_field.dart';
import 'package:flutter_base/src/features/notification/presentation/imports/presentaion_imports.dart';
import 'package:flutter_base/src/features/real_estate/presentation/imports/presentaion_imports.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:ui' as ui;
import 'package:flutter/material.dart' as mat;
import '../../domain/imports/domain_imports.dart';

part '../cubit/map_cubit.dart';
part '../cubit/map_state.dart';
part '../screens/map_screen.dart';
part '../widgets/map_body.dart';
