import 'dart:io';
import 'dart:ui' as mat;
import 'package:flutter_base/src/core/extensions/sized_box_helper.dart';
import 'package:flutter_base/src/core/widgets/login_required_dialog.dart';
import 'package:intl/intl.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_base/src/config/language/locale_keys.g.dart';
import 'package:flutter_base/src/config/res/assets.gen.dart';
import 'package:flutter_base/src/config/res/color_manager.dart';
import 'package:flutter_base/src/config/res/constants_manager.dart';
import 'package:flutter_base/src/core/extensions/context_extension.dart';
import 'package:flutter_base/src/core/extensions/global_scaffold.dart';

import 'package:flutter_base/src/core/extensions/text_style_extensions.dart';
import 'package:flutter_base/src/core/extensions/validate_form_field.dart';
import 'package:flutter_base/src/core/extensions/widget_extension.dart';
import 'package:flutter_base/src/core/helpers/helpers.dart';
import 'package:flutter_base/src/core/helpers/validators.dart';
import 'package:flutter_base/src/core/navigation/navigator.dart';
import 'package:flutter_base/src/core/shared/base_state.dart';
import 'package:flutter_base/src/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:flutter_base/src/core/widgets/base_status_buidler.dart';
import 'package:flutter_base/src/core/widgets/buttons/loading_button.dart';
import 'package:flutter_base/src/core/widgets/custom_messages.dart';
import 'package:flutter_base/src/core/widgets/drop_down_button.dart';
import 'package:flutter_base/src/core/widgets/image_widgets/cached_image.dart';
import 'package:flutter_base/src/core/widgets/pick_files_widget.dart';
import 'package:flutter_base/src/core/widgets/text_fields/default_text_field.dart';
import 'package:flutter_base/src/features/auth/data/models/city_model.dart';
import 'package:flutter_base/src/features/auth/domain/imports/domain_imports.dart';
import 'package:flutter_base/src/features/home/presentation/imports/presentaion_imports.dart';
import 'package:flutter_base/src/features/map/presentation/imports/presentaion_imports.dart';
import 'package:flutter_base/src/features/real_estate/domain/imports/domain_imports.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

import '../../../../config/res/app_sizes.dart';
import '../../data/imports/data_imports.dart';
import '../models/property_details_model.dart';

part '../cubit/real_esate/real_esate_cubit.dart';
part '../cubit/real_esate/real_esate_state.dart';
part '../cubit/add_proberty/add_property_cubit.dart';
part '../cubit/add_proberty/add_property_state.dart';
part '../widgets/real_esate_body.dart';
part '../screens/real_esate_screen.dart';
part '../screens/real_esate_details_screen.dart';
part '../screens/share_images_screen.dart';
part '../widgets/real_esate_details_body.dart';
part '../screens/add_property_screen.dart';
part '../widgets/add_property_bottom_sheet.dart';
part '../widgets/properties_app_bar_filter.dart';

